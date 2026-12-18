@TestOn('browser')
library notifly_flutter_web_test;

import 'dart:async';
import 'dart:html';
import 'dart:js' as js;

import 'package:flutter_test/flutter_test.dart';
import 'package:notifly_flutter_web/notifly_flutter_web.dart';

void main() {
  test('applies only the latest pending setting, then forwards immediately',
      () async {
    final calls = <Object>[];
    final plugin = NotiflyFlutterWeb();
    final head = js.JsObject.fromBrowserObject(document.head!);
    final appendChild = head['appendChild'] as js.JsFunction;
    final originalSdk = js.context['notifly'];
    addTearDown(() {
      head.deleteProperty('appendChild');
      js.context['notifly'] = originalSdk;
    });

    // Simulate the CDN script loading without making an external request.
    head['appendChild'] = (dynamic node) {
      if (node is ScriptElement && node.src.contains('notifly-js-sdk@')) {
        js.context['notifly'] = js.JsObject.jsify({
          'setSdkType': (String _) {},
          'setSdkVersion': (String _) {},
          'initialize': (dynamic _) {},
          'setEventLoggingEnabled': (bool value) {
            calls.add(value);
          },
          'trackEvent': (String name, dynamic _, dynamic keys) {
            calls.add(name);
          },
        });
        scheduleMicrotask(() => node.dispatchEvent(Event('load')));
        return node;
      }
      return appendChild.apply([node], thisArg: head);
    };

    await plugin.setEventLoggingEnabled(true);
    final loading = plugin.initialize('project', 'user', 'user');
    await plugin.setEventLoggingEnabled(false);
    await loading;
    expect(calls, [false]);

    await plugin.trackEvent('view', null, null);
    final resume = plugin.setEventLoggingEnabled(true);
    expect(calls, [false, 'view', true]);
    await resume;
    await plugin.setEventLoggingEnabled(false);
    expect(calls, [false, 'view', true, false]);
  });
}
