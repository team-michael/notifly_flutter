<p align="left">
  <img src="https://docs.notifly.tech/ko/img/logo.svg"/>
</p>

## Notifly Flutter Plugin

[![Pub](https://img.shields.io/pub/v/notifly_flutter.svg)](https://pub.dev/packages/notifly_flutter)

[Notifly](https://notifly.tech/) is a versatile messaging service for mobile and web apps. This SDK simplifies the integration of your Flutter iOS and Android apps with Notifly.

### Installation
See the [Setup Guide](https://docs.notifly.tech/en/developer-guide/flutter-sdk) for setup instructions.

#### iOS with CocoaPods

Set `platform :ios, '15.0'` or later in `ios/Podfile` and set the same deployment target in Xcode. For `notifly_flutter` 2.6.3, add the following declaration inside the existing `Runner` target in `ios/Podfile`.

```ruby
pod 'notifly_sdk', :git => 'https://github.com/team-michael/notifly-ios-sdk.git', :tag => '2.10.1'
```

CocoaPods downloads the matching NotiflyCore XCFramework as part of `notifly_sdk`. If you use a notification service extension, use the same tag in the extension target.

```ruby
pod 'notifly_sdk_push_extension', :git => 'https://github.com/team-michael/notifly-ios-sdk.git', :tag => '2.10.1'
```

Run `flutter pub get`, then run the command for your setup in the `ios` directory.

- Fresh install: `pod install`
- Upgrade an existing `notifly_sdk` installation: `pod update notifly_sdk --no-repo-update`
- Upgrade with the notification service extension: `pod update notifly_sdk notifly_sdk_push_extension --no-repo-update`

### Change Log
See the [changelog](https://pub.dev/packages/notifly_flutter/changelog) for a complete change log of every released version.
