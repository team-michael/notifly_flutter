// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:notifly_flutter_platform_interface/src/method_channel_notifly_flutter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const kPlatformName = 'platformName';

  group('$MethodChannelNotiflyFlutter', () {
    late MethodChannelNotiflyFlutter methodChannelNotiflyFlutter;
    final log = <MethodCall>[];

    setUp(() async {
      methodChannelNotiflyFlutter = MethodChannelNotiflyFlutter();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(methodChannelNotiflyFlutter.channel,
              (MethodCall methodCall) async {
        log.add(methodCall);
        switch (methodCall.method) {
          case 'getPlatformName':
            return kPlatformName;
          default:
            return null;
        }
      });
    });

    tearDown(log.clear);

    test('setEventLoggingEnabled forwards both boolean values', () async {
      await methodChannelNotiflyFlutter.setEventLoggingEnabled(false);
      await methodChannelNotiflyFlutter.setEventLoggingEnabled(true);

      expect(log, [
        isMethodCall('setEventLoggingEnabled', arguments: {'enabled': false}),
        isMethodCall('setEventLoggingEnabled', arguments: {'enabled': true}),
      ]);
    });

    test('getPlatformName', () async {
      final platformName = await methodChannelNotiflyFlutter.getPlatformName();
      expect(
        log,
        <Matcher>[isMethodCall('getPlatformName', arguments: null)],
      );
      expect(platformName, equals(kPlatformName));
    });
  });
}
