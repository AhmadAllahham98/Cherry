# Cherry

Cherry is an Android-first Flutter demo of a community for adult Muslim women. It runs locally with fictional profiles and bundled media. The eligibility and ID approval screens simulate entry to the community. No identity document, credentials or backend configuration is needed. [MVP specification](https://app.notion.com/p/426820cbb77e81dd9e72d39e5475f928)

## Run on Android

Use Flutter stable with Dart 3.14 or later in the 3.x series, the Android SDK and an emulator or USB-connected device. This project was developed with Flutter 3.50.1 and Dart 3.14.0. Run the following in the project root.

```sh
flutter doctor -v
flutter pub get
flutter devices
flutter run -d emulator-5554
```

Replace `emulator-5554` with the device ID from `flutter devices`. The first build needs network access for packages and Android build tools. If the SDK manager reports that NDK 28.2.13676358 is missing, install that version under **Android Studio → SDK Manager → SDK Tools → NDK (Side by side) → Show Package Details**.

## Demo walkthrough

1. Enter a fictional name, check both eligibility statements and tap **Continue**. Select **Simulate approval** to enter the feed.
2. Like a post. Choose **Create post**, select a bundled sample or a gallery image, add a caption and publish. The new post appears first. The close button discards an unpublished draft.
3. Close and reopen Cherry. The approved session, posts, copied images and likes are stored on this device.
4. Use a post’s share button to select a fictional friend and see a local confirmation. Swipe vertically in **Shorts** and use the playback control beneath each video.
5. Open a sample product in **Store** or read an article in **Blogs**.
6. Open the profile button in the top bar. **Sign out** returns to onboarding and keeps this device’s shared demo feed, including its likes. **Reset demo** asks for confirmation, removes the profile and published gallery copies, and restores the original posts and like counts. The original photos in the device gallery stay in place.

## Feature status

| Feature | Status | Behavior |
| --- | --- | --- |
| Eligibility and ID | Simulated | Both self-attestations and explicit demo approval gate entry. An ID cannot establish faith. |
| Feed and composer | Working | Scroll, like/unlike, create, cancel and publish. Gallery images are copied into app documents. |
| Shorts | Working with preview fallback | Five bundled TikTok videos play on loop. Only the active page owns a player. Playback pauses in the background. Unavailable clips have a labeled preview. |
| Friend sharing | Simulated | Local confirmation for a fictional recipient. |
| Store | Preview | Three sample items with prices and details. |
| Blogs | Working, sample content | Three original articles with full reading views. |
| Production services | Deferred | Identity verification, authentication, eligibility policy, moderation, screenshot protection, multi-user sync, real messaging, stories, payments and monetization. |

## Architecture and design-system handoff

- `lib/main.dart` opens the local repository and shows onboarding or the tab shell according to the saved session.
- `lib/app/shell.dart` owns navigation, profile actions and Android image-picker recovery.
- `lib/app/theme.dart` is the styling entry point. Replace the seed palette, typography on `ThemeData`, layout tokens, icon choices, card style and button themes here. Feature screens use semantic text styles and theme colors.
- `lib/features/` contains onboarding, feed, composer, Shorts, Store and Blogs. Screen layouts can change independently of persistence.
- `lib/data/models.dart` and `catalog.dart` hold the data types and fictional content. Bundled illustrations and TikTok videos live under `assets/`, registered in `pubspec.yaml`.
- `lib/data/repository.dart` serializes writes and publishes state changes after local saves. A versioned JSON snapshot uses shared preferences. Gallery posts reference files in the application documents directory’s `cherry-media` folder.

## Validation

```sh
flutter analyze
flutter test
flutter build apk --debug
```

### Verified results

- `flutter pub get` resolved dependencies. `flutter analyze` reported no issues. `flutter test` passed all three tests.
- The widget tests cover the eligibility gate, publishing a bundled image, liking, sharing, product and article details, sign-out, and canceling a draft or reset. The repository test reopens saved state, checks copied media after source removal, exercises queued likes and failed image imports, and verifies reset cleanup.
- `flutter build apk --debug` produced `build/app/outputs/flutter-apk/app-debug.apk`. The debug APK was installed and smoke-tested on the Android 17 x86-64 emulator (API 37).
- The emulator walkthrough covered simulated approval, liking a seeded post, selecting a photo through the native gallery picker, publishing it and seeing it after a force-stop and relaunch. Both Shorts initialized, playback controls responded and a vertical swipe opened the second clip. Product and article details opened. Reset returned the app to onboarding.
- Physical devices, release builds, interrupted Android gallery recovery and the unavailable-video fallback were not exercised.
