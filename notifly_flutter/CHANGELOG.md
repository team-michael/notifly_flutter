# 0.1.1

- Initial release of this plugin.

# 0.1.2

- Add compatibility with AGP <4.2

# 0.1.4

- Nullable userId in setUserId.

# 1.0.0

- Official release: Transitioned from beta to stable version.

# 1.0.1

- Android Push Notification Handling Improvement: Resolved an issue preventing URLs from opening when the app was previously opened by another push notification.

# 1.0.2

- Android Push Notification Handling Improvement: Utilized TaskStackBuilder for creating pending intents, ensuring proper navigation through app hierarchy.

# 1.0.3

- Android: Implement setLogLevel function for testing in development.

# 1.1.0

- Remove dependency on FCM for notifly in app messaging.

# 1.1.1

- Fix issue with notifly in app messaging.

# 1.1.2

- Android In-App Message: Fix background transparency issue.

# 1.1.4

- Android In-App Message: Improve stability, fix rounded corners issue. As of 1.1.3, the in-app message will be displayed only for devices of API level 30 (Red Velvet Cake) and above.

# 1.1.5

- Android: Removed material dependency.

# 1.1.6

- Android: Bumped compileSdkVersion to 33.

# 1.1.7

- iOS: Fix issue with type casting of user properties.

# 1.1.8

- In-App Message: Now in-app modals won't be dismissed when the user taps on the background by default. It is configurable via the notifly console when creating the in-app message from the template.
- In-App Message: In-app messages are now displayed after the content is available. Previously, the in-app messages were displayed even if the content was not yet available, causing the temporal white-screen issue especially when the size of the content is large.

# 1.2.0

- In-App-Messsage: Improved stability and performance.
- In-App-Messsage: Fix problems which occur when the url of main button is invalid.

# 1.2.4

- android: fix issue with invocation misordering between `setUserId` and `setUserProperties`

# 1.3.0

- web: support method for requesting permission
- android: bump Android SDK version from 1.3.2 to 1.4.0
- ios: bump iOS SDK version from 1.3.0 to 1.3.2

# 1.3.1

- ios: bump iOS SDK version from 1.3.2 to 1.4.0

# 1.3.2

- web: remove unnecessary log

# 1.3.3

- web: remove unnecessary log

# 1.3.4

- web: bump Web SDK version from 2.7.4 to 2.7.5

# 1.3.5

- web: make `initialize` method asynchronous

# 1.3.6

- android: Separate notification channels based on the importance of the notification
- android: Importance of the notification is now determined by the imp field in the push notification data payload
- web: bump Web SDK version from 2.7.5 to 2.7.8

# 1.3.7

- android: fix issue with app restart when the push notification is clicked on foreground state.

# 1.4.0

- android: Bump Android native SDK version from 1.4.3 to 1.5.0
  - Lots of improvements for push notification feature.
    - Application lifecycle listeners are added to avoid redundant session start logging.
    - Application lifecycle listeners are added to avoid redundant fetching of user states.
  - Push notification click event handler interface is added to allow developers to customize push
    notification click events.
  - Okhttp3 dependency is now removed from the SDK.
  - Proguard rules and consumer proguard rules are re-organized to avoid unexpected behavior.

# 1.5.0

- ios: bump iOS SDK version from 1.4.0 to 1.7.0
- add privacy manifest

# 1.5.1-rc1

- Downgrade minimum required dart sdk version to 2.12.0

# 1.6.0

- THIS VERSION IS PROBLEMETIC FOR IOS PLATFORM. PLEASE DO NOT USE THIS VERSION!!!

# 1.7.0

- Downgrade minimum required dart sdk version to 2.12.0
- Use Android Native SDK version to 1.6.0
- Use iOS Native SDK version to 1.9.0

# 1.8.0

- Downgrade minimum required dart sdk version to 2.12.0
- Now SDK automatically tracks the current timezone configuration of device
- Introducing new methods: `setEmail`, `setPhoneNumber`, `setTimezone`

# 1.8.2

- Use iOS Native SDK version 1.10.1

# 1.9.0

- Use Android Native SDK version 1.8.2
- Use iOS Native SDK version 1.13.1

# 1.9.1

- Use ios Native SDK version 1.14.0
  - feat: support user metadata condition for in-app-message campaign

# 1.9.2

- Change event tracking partition key as notifly_device_id

# 1.10.0

- Added `getNotiflyUserId` method to get the Notifly user ID.

# 1.11.0

- Support in-app message template with transparent background.

# 1.12.0

- Force software rendering for in-app message WebView to avoid hardware acceleration issues on Samsung Galaxy S25 device family.
- Add event logs when push notification delivery is not successful.

# 2.0.1

- Update Logger version to 2.6.1

# 2.0.2

- Fix Build issue

# 2.1.0

- Add in-app message event listener support via `NotiflyPlugin.inAppEvents` stream
- Add `InAppMessageEvent` model for handling in-app message events
- Implement EventChannel-based streaming for cross-platform event handling

# 2.1.1

- android: Use Android Native SDK version 1.18.6
- ios: Use iOS Native SDK version 2.2.0 (resolves race conditions between APNs/FCM token publisher, promise, and timeout, preventing rare runtime crashes, and ensures consistent token state updates)

# 2.1.2

- android: Use Android Native SDK version 1.19.0 (support cancellation conditions for in-app message campaigns)
- ios: Use iOS Native SDK version 2.3.0 (support cancellation conditions for in-app message campaigns)

# 2.2.0

- android: Use Android Native SDK version 1.20.0 (real-time campaign sync via SSE channel)
- ios: Use iOS Native SDK version 2.5.0 (real-time campaign sync via SSE channel)

# 2.3.0

- android: Use Android Native SDK version 1.21.0 (ad push opt-out)
- ios: Use iOS Native SDK version 2.6.0 (ad push opt-out)

# 2.3.1

- android: Use Android Native SDK version 1.21.1 (in-app popup onUserLeaveHint fix)

# 2.4.0

- android: Use Android Native SDK version 1.22.0

# 2.5.0

- android: Use Android Native SDK version 1.23.0 (current-event count targeting and stable retry event IDs)
- ios: Use iOS Native SDK version 2.7.0 (track events before APNs token registration completes)

# 2.6.0-alpha.1

- android: Use Android Native SDK version 1.24.0-alpha.1 with the shared KMP Core.
- ios: Use iOS Native SDK version 2.8.0-alpha.1 with the shared KMP Core.
- web: Use JavaScript SDK version 2.21.0-alpha.1 with the shared KMP Core.
- Align all Flutter packages at 2.6.0-alpha.1. No Flutter API changes are required.

# 2.6.0

- Upgrade Android SDK to `1.24.0`, iOS SDK to `2.8.0`, and JS SDK to `2.21.0`.
- Support KMP-based popup personalization and shared user ID handling through the underlying SDKs.
- Inherit five-second suppression of unchanged user-property updates.
- Web also gains SSE campaign sync, popup cancellation, and targeting fixes from the JS upgrade.
- Align all Flutter packages at `2.6.0` without public API changes.

# 2.6.1

- Upgrade Android SDK to `1.24.3` to fix ad push notification crashes on Android 9 and earlier and in-app message crashes from late WebView callbacks.
- Keep the unsubscribe row visible in expanded image ad notifications on Android.
- Android native in-app message button event listeners now run on the main thread.

# 2.6.2

- iOS: Use Notifly iOS SDK `2.9.0` to migrate existing user and device identifiers to Keychain.
- Web: Use Notifly JS SDK `2.23.0` to encrypt persisted identifiers and keep user state in memory.
- Align the umbrella, Android, iOS, web, and platform interface packages at 2.6.2.

# 2.6.3

- Android: Use Notifly Android SDK `1.25.0` for shared KMP popup targeting and account-switch fixes.
- Web: Use Notifly JS SDK `2.24.0` for shared KMP popup targeting, event parameter handling, and campaign sync fixes.
- Use Notifly iOS SDK `2.10.1`. Follow the README to add the GitHub tag to your iOS app's Podfile and update the notification service extension if you use one.
- Align the umbrella, Android, iOS, web, and platform interface packages at 2.6.3.

# 2.7.0

- Make `password` optional in `NotiflyPlugin.initialize`. Existing calls can still pass it, and its value is ignored.
- Use the Android, iOS, web, and platform interface packages at 2.6.3.

# 2.7.1

- Install the Web, iOS, Android, and platform interface packages at 2.7.1 by default.

# 2.8.0

- Add `NotiflyPlugin.setEventLoggingEnabled(bool enabled)` to control custom event uploads on Android, iOS and Web. Local event counts, popup evaluation and SDK-generated events continue when uploads are disabled.
- Use Android SDK `1.28.0`, iOS SDK `2.13.0` and JS SDK `2.25.0`. Update your iOS Podfile to tag `2.13.0` for the app and any notification service extension.
