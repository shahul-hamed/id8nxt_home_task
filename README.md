# Field Notes

A two-screen Flutter journal for Android and iOS. Save a visit with or without a shop-front photo even in airplane mode. The app confirms the save once SQLite commits the visit and its images.

[Watch the Android demo (MP4, 76 seconds)](docs/demo.mp4)

The demo shows the photo workflow. It predates the optional-photo change, so the form in the video still shows an asterisk. The current app accepts just a shop name and outcome.

The recording uses a Pixel 6 emulator with a simulated camera image. It shows an offline save, a cold restart, a simulated HTTP 503 and automatic recovery. The app switch was trimmed and the final synced view was captured separately in the same session.

| Saved offline | After retry |
| --- | --- |
| <img src="docs/offline.png" width="260" alt="Pending visit in airplane mode"> | <img src="docs/synced.png" width="260" alt="Synced visit with expanded photo"> |

## Run locally

Use Flutter 3.29.3 with Dart 3.7.2, an Android SDK and emulator or device, or macOS with Xcode and CocoaPods for iOS. Start a device first. On an iOS simulator, use Gallery with a photo added to the simulator. Camera capture requires a physical iPhone.

```sh
flutter doctor
flutter pub get
flutter devices
flutter run
```

If multiple devices are connected, pass `-d DEVICE_ID` to Flutter. Generated Freezed and JSON files are included. After changing annotated classes, regenerate them with `dart run build_runner build --delete-conflicting-outputs`.

## Log a visit

1. Open **Today’s visits** and choose **Log visit**.
2. Enter a shop name, select an outcome, and optionally add a note.
3. Optionally attach a shop-front photo using **Camera** or **Gallery**. Tap **Save visit**.
4. The newest card appears first. Tap it to see the full note, photo and any retry action. The totals count only the current local day.

## Reproduce offline sync and retries

Start a fresh run with one simulated failure per process.

```sh
flutter run --dart-define=FAIL_FIRST=1
```

1. Enable airplane mode and turn off Wi-Fi. Save a visit and check **Pending**.
2. Force-stop the app and reopen it from its icon, keeping the device offline. Expand the card to verify the photo survived.
3. Restore connectivity. The first attempt transitions from **Syncing** to **Failed**. After about five seconds it retries and becomes **Synced**.
4. To retry sooner, expand the failed card and tap **Retry**, or use the header sync button for all outstanding visits. Omit the define for normal success.

The local Dio adapter consumes multipart requests and acknowledges the visit UUID. It simulates network latency and deduplicates UUIDs in memory for the current process. **Synced** means the stub acknowledged the upload. There is no remote backup. The connectivity plugin reports network interfaces, so a connected Wi-Fi network without internet can still reach the stub.

## Architecture and storage

- **Application** (`lib/app`) configures dependencies with get_it and providers, sets the Material theme and handles lifecycle events.
- **Shared infrastructure** (`lib/core`) opens and migrates SQLite, configures Dio and the local stub, and interprets connectivity changes.
- **Visits** (`lib/features/visits`) contains the presentation, domain and data layers described below.

- **Presentation** uses Material 3 and three BLoCs. VisitsBloc observes SQLite changes, LogVisitBloc manages photo selection and saving, and SyncBloc serializes upload passes and schedules retries. Freezed generates immutable values and event types.
- **Domain** defines the visit, journal and upload contracts. SyncService applies retry and acknowledgment rules independently of Flutter.
- **Data** implements the journal with sqflite and uploads through Dio. For a real service, replace the stub adapter, configure the endpoint and enforce durable server-side idempotency using the supplied UUID.
- **Persistence** uses one atomic row insert for metadata and any optional JPEG and thumbnail. List queries skip full images. The database stores epoch timestamps, attempt counts, retry deadlines and errors. Photos consume device storage. Clearing app data or uninstalling removes local records.
- **Recovery** runs after startup, resume, save and reconnection. Interrupted uploads return to pending. The queue includes previous days even though the UI only shows today. Transient failures back off for 5, 10, 20, 40, 80 and 160 seconds, then five minutes unless a longer server delay applies. Permanent client errors wait for manual retry. No background worker runs after termination.

## Verification

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test --coverage
flutter build apk --debug
flutter build ios --simulator
```

The suite exercises file-backed SQLite restart recovery, photos, queue ordering, retry timing, duplicate requests, BLoC save failures and duplicate submissions, form validation, sync labels and manual retry. The Android recording covers the device workflow. The iOS simulator build was compiled without a physical iPhone camera test.
