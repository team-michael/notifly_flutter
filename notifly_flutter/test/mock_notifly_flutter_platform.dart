import 'package:mocktail/mocktail.dart';
import 'package:notifly_flutter_platform_interface/notifly_flutter_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockNotiflyFlutterPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements NotiflyFlutterPlatform {}
