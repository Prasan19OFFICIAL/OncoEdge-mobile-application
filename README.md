# OncoEdge — community care, connected

Hackathon screening and referral prototype: Flutter field app, clinic/district dashboard, Node 24 and SQLite.

## Implemented

- Offline camp sessions, consecutive registration and multiple lesions per patient.
- Hive local records, consent-gated sync queue, revision acknowledgements, retry and returned clinician feedback.
- Image resizing/EXIF removal, brightness/detail checks and worker framing confirmation.
- Source-labelled manual ABCDE/history, worker-selected priority and unable-to-assess state.
- Offline PDF evidence/referral and QR reference, English/Hindi explanation and verified local voice fallback.
- Clinic evidence queue and separate versioned reviews; district aggregates only; separate synthetic demo records.

## Launch the built web demo

Requires Node.js 24 or later. No npm installation needed.

    node server/index.mjs

Leave the terminal open. It prints temporary worker, clinic and district keys.

1. Open http://127.0.0.1:8787/app/ and choose Try demo.
2. In Sync & settings, enter http://127.0.0.1:8787 and the printed worker key. Save and sync.
3. Open http://127.0.0.1:8787/, enter the clinic key and enable Demo data.
4. Open a case, record a synthetic clinician review, save. Sync the field app again to receive it.
5. Sign out and use the district key for aggregate reporting.

Generated keys change after restart; SQLite records persist under server/data. Use the same hostname and port: localhost and 127.0.0.1 have separate browser storage. See server/README.md for environment configuration.

## Build and test from source

    flutter pub get
    flutter analyze
    flutter test
    node --test server/test/*.test.mjs
    flutter build web --base-href /app/ --no-web-resources-cdn --no-wasm-dry-run
    node tools/prepare-web.mjs
    node server/index.mjs

On this workstation flutter.bat hangs. Use tools/flutter.ps1 instead, e.g. `& .\tools\flutter.ps1 test`. It defaults to C:\dev\flutter and redirects tool state into .local-tools. Pass -FlutterRoot for a different SDK.

Android requires JAVA_HOME and Android SDK. Installed JDK here: C:\Program Files\Microsoft\jdk-17.0.20.101-hotspot. Then run `& .\tools\flutter.ps1 build apk --release`.

For a connected Android device, `adb reverse tcp:8787 tcp:8787` forwards device localhost to the computer. Use http://127.0.0.1:8787 in the app. Remote connections require HTTPS. Current signing is for a local prototype, not store publication.

## Offline and data behavior

Native records save without a server. Web requires an initial online load to cache application files; run prepare-web after every build. The service worker caches app files only, never API/medical responses. Records live in IndexedDB. Clearing site data removes local records; avoid private browsing for persistent camp work.

Manual sync sends all consented pending live/demo records, with separate dashboard views. Failed uploads stay queued. A synced workspace remains linked to its server URL to avoid misattributed reviews/acknowledgements; key rotation is supported. Withdrawing consent prevents future upload but does not erase an already-shared record.

## Clinical and deployment limits

No trained diagnostic model is bundled. ABCDE/history/priority are worker-recorded; capture checks do not detect malignancy. No validated probability or performance claim is made. Text/thresholds need clinical and language validation. Use synthetic data for demonstrations.

Shared role keys are prototype credentials, not individual accounts. Local and SQLite databases are not encrypted by this prototype. Production needs clinical validation, staff accounts, encryption, retention/access controls, backups and HTTPS. Reference IDs and images are pseudonymous, not guaranteed anonymous. iOS/device camera, voice and printing need platform testing.

## Save progress

    & .\tools\checkpoint.ps1 -Label checkpoint

Source ZIP excludes databases, credentials, caches and builds; it is not a patient-data backup.

## One-link local demonstration

Open http://127.0.0.1:8787/ for the unified entry page. Choose Open Worker App, or enter clinic key `local-clinic-demo-access-only`. Worker sync key: `local-worker-demo-access-only`. The start-demo.cmd launcher now configures these fixed local demonstration keys and binds only to 127.0.0.1. Running node server/index.mjs directly still uses generated keys unless environment variables are set. From the worker website, Clinic / Home returns to the same entry page. Close/reopen existing worker tabs once while online to install an updated offline app shell.
