import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notifly_flutter/notifly_flutter.dart';
import 'package:notifly_flutter_platform_interface/notifly_flutter_platform_interface.dart';

import 'mock_notifly_flutter_platform.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('initializes without a password', () async {
    const projectId = 'test-project';
    const username = 'test-user';
    final platform = MockNotiflyFlutterPlatform();
    NotiflyFlutterPlatform.instance = platform;
    when(
      () => platform.initialize(projectId, username, username),
    ).thenAnswer((_) async {});

    await NotiflyPlugin.initialize(projectId: projectId, username: username);

    verify(() => platform.initialize(projectId, username, username)).called(1);
  });
}
