<p align="left">
  <img src="https://docs.notifly.tech/ko/img/logo.svg"/>
</p>

## Notifly Flutter Plugin

[![Pub](https://img.shields.io/pub/v/notifly_flutter.svg)](https://pub.dev/packages/notifly_flutter)

[Notifly](https://notifly.tech/) is a versatile messaging service for mobile and web apps. This SDK simplifies the integration of your Flutter iOS and Android apps with Notifly.

### Installation
See the [Setup Guide](https://docs.notifly.tech/en/developer-guide/flutter-sdk) for setup instructions.

#### iOS with CocoaPods

Set `platform :ios, '15.0'` or later in `ios/Podfile` and set the same deployment target in Xcode. Add the following declaration inside the existing `Runner` target in `ios/Podfile`. Replace any previous `notifly_sdk` declaration.

```ruby
pod 'notifly_sdk', :git => 'https://github.com/team-michael/notifly-ios-sdk.git', :tag => '2.10.1'
```

Remove any direct `notifly_core` declaration. The app SDK installs the matching NotiflyCore XCFramework. If you use a notification service extension, replace its existing Notifly declaration and use the same tag.

```ruby
pod 'notifly_sdk_push_extension', :git => 'https://github.com/team-michael/notifly-ios-sdk.git', :tag => '2.10.1'
```

Run `flutter pub get`, then run the command for your setup in the `ios` directory.

- Fresh install: `pod install`
- Upgrade an existing `notifly_sdk` installation: `pod update notifly_sdk --no-repo-update`
- Upgrade with the notification service extension: `pod update notifly_sdk notifly_sdk_push_extension --no-repo-update`

### Initialization

Starting with `notifly_flutter` 2.7.0, initialize the SDK with your project ID and username. Existing calls that pass `password` still work, and the SDK ignores that argument.

```dart
await NotiflyPlugin.initialize(
  projectId: 'YOUR_PROJECT_ID',
  username: 'YOUR_USERNAME',
);
```

### Change Log
See the [changelog](https://pub.dev/packages/notifly_flutter/changelog) for a complete change log of every released version.
