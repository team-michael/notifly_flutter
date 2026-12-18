import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notifly_flutter/notifly_flutter.dart';
import 'package:notifly_flutter_platform_interface/notifly_flutter_platform_interface.dart';

import 'mock_notifly_flutter_platform.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NotiflyFlutter', () {
    late NotiflyFlutterPlatform notiflyFlutterPlatform;

    setUp(() {
      notiflyFlutterPlatform = MockNotiflyFlutterPlatform();
      NotiflyFlutterPlatform.instance = notiflyFlutterPlatform;
    });

    group('getPlatformName', () {
      test('returns correct name when platform implementation exists',
          () async {
        const platformName = '__test_platform__';
        when(
          () => notiflyFlutterPlatform.getPlatformName(),
        ).thenAnswer((_) async => platformName);

        final actualPlatformName = await getPlatformName();
        expect(actualPlatformName, equals(platformName));
      });

      test('throws exception when platform implementation is missing',
          () async {
        when(
          () => notiflyFlutterPlatform.getPlatformName(),
        ).thenAnswer((_) async => null);

        expect(getPlatformName, throwsException);
      });
    });

    test('forwards custom events while uploads are disabled', () async {
      const params = {'category': 'books'};
      const keys = ['category'];
      when(() => notiflyFlutterPlatform.setEventLoggingEnabled(any()))
          .thenAnswer((_) async {});
      when(() => notiflyFlutterPlatform.trackEvent('view', params, keys))
          .thenAnswer((_) async {});

      await NotiflyPlugin.setEventLoggingEnabled(false);
      await NotiflyPlugin.trackEvent(
        eventName: 'view',
        eventParams: params,
        segmentationEventParamKeys: keys,
      );
      await NotiflyPlugin.setEventLoggingEnabled(true);

      verifyInOrder([
        () => notiflyFlutterPlatform.setEventLoggingEnabled(false),
        () => notiflyFlutterPlatform.trackEvent('view', params, keys),
        () => notiflyFlutterPlatform.setEventLoggingEnabled(true),
      ]);
      verifyNoMoreInteractions(notiflyFlutterPlatform);
    });

    test('reports a failed upload setting to the caller', () async {
      when(() => notiflyFlutterPlatform.setEventLoggingEnabled(false))
          .thenAnswer((_) async => throw StateError('bridge unavailable'));

      await expectLater(
        NotiflyPlugin.setEventLoggingEnabled(false),
        throwsStateError,
      );
    });

    test('accepts a legacy password without forwarding it', () async {
      const projectId = 'test-project';
      const username = 'test-user';
      const legacyPassword = 'legacy-password';
      when(
        () => notiflyFlutterPlatform.initialize(projectId, username, username),
      ).thenAnswer((_) async {});

      final Future<void> Function({
        required String projectId,
        required String username,
        required String password,
      }) initialize = NotiflyPlugin.initialize;
      await initialize(
        projectId: projectId,
        username: username,
        password: legacyPassword,
      );
      verify(
        () => notiflyFlutterPlatform.initialize(projectId, username, username),
      ).called(1);
    });
  });
}
