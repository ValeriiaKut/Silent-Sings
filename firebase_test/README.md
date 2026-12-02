# Firebase integration tests

These tests use the Firebase Authentication and Cloud Firestore emulators with
the repository's `firestore.rules`. They use the isolated `demo-handlehero`
project ID and do not connect to the production Firebase project.

Requirements: Node.js, npm, and a Java JDK. From the repository root, install
the test dependencies and run:

```sh
npm --prefix firebase_test install
npm --prefix firebase_test run test:emulator
```

The tests cover email/password registration and sign-in, participant access to
friend requests and acceptance, a 10-coin transfer between accepted friends,
and rejection of a second transfer within 24 hours. They test Firebase service
behavior and security rules; they do not launch the Flutter UI.
