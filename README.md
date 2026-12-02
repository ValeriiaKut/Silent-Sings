# Silent Sings

HandleHero is a gamified mobile learning app for selected letters of the American Sign Language (ASL) fingerspelling alphabet. Learners study handshapes, complete short exercises, and can check a handshape with the phone camera.

The interface uses a pixel-art adventure-game style. Learning is organized into levels, with exercises, a camera practice mode, a letter dictionary, user profiles, and social features.

> HandleHero teaches selected ASL fingerspelling handshapes. It does not translate full ASL utterances and is not a substitute for learning sign language.

## Contents

- [Features](#features)
- [Learning flow](#learning-flow)
- [Handshape recognition](#handshape-recognition)
- [Architecture](#architecture)
- [Technology stack](#technology-stack)
- [Run the app](#run-the-app)
- [Train the model](#train-the-model)
- [Testing](#testing)
- [Project structure](#project-structure)
- [Limitations and future work](#limitations-and-future-work)

## Features

- A learning map with 12 levels: nine regular levels and three mixed challenge levels.
- Flashcards for studying the handshapes in each level.
- Four exercise types: identify a letter from a handshape, choose a handshape for a letter, match pairs, and complete a missing letter in a sentence.
- Mixed challenges that combine the four exercise types.
- Camera-based recognition of selected static handshapes.
- Lives and virtual coins used by the exercise and reward systems.
- Email and password registration and sign-in with Firebase Authentication.
- User profiles and coin balance stored in Cloud Firestore, with a local balance cache.
- A dictionary for browsing the supported letters.
- Friend requests and coin gifts.
- Free camera practice for checking handshapes.

## Learning flow

1. The user signs in or creates an account.
2. The user selects a level from the map. A regular level teaches three letters; a mixed challenge reviews letters from the preceding regular levels.
3. The user reviews the letters with flashcards.
4. The user completes exercises and receives feedback on each answer.
5. Incorrect answers consume lives. When all lives are used, the user can restart the level, return to the map, or continue by spending coins.
6. In camera challenges, the app displays a target letter and checks the recognized handshape.

Each mixed challenge contains 16 tasks: four of each exercise type. Task order and the letters assigned to tasks are randomized.

## Handshape recognition

The app uses the `hand_detection` package to detect 21 hand landmarks. The landmarks are normalized and converted into a 42-value feature vector using the x and y coordinates. The wrist is used as the origin, the palm scale is normalized, and the horizontal coordinate is mirrored for the left hand.

The TensorFlow Lite model in `assets/model.tflite` classifies 25 output classes, A–Y. The model includes a J class for a static hand configuration, but it does not recognize the movement used to form J. There is no Z class. Camera predictions are stabilized with a voting filter over recent frames; this does not make the classifier a dynamic sign recognizer.

Recognition quality can vary with lighting, hand position, distance from the camera, partial occlusion, and device camera quality. The app does not recognize complete ASL sentences.

## Architecture

The app is written in Flutter and uses BLoC for state management in selected features.

- `HomeBloc` manages the home screen state and coin balance. Coin operations are delegated to `HomeRepository`, which uses Firestore and a local cache.
- `LevelBloc` manages lives, mistakes, and level resets.
- `Exercise1Bloc`–`Exercise4Bloc` manage the four regular exercise types.
- `MixedChallengeBloc` manages the mixed challenge tasks and answers.
- `CameraBloc` coordinates camera states, challenge progress, and recognition results. Camera operations are handled by `CameraServiceContract` and its implementation.

Views dispatch events and render BLoC states. Firebase Authentication handles account sign-in, while Cloud Firestore stores selected profile and social data.

## Technology stack

- Flutter and Dart
- `flutter_bloc` for state management
- Firebase Authentication
- Cloud Firestore
- `shared_preferences` for a local coin balance cache
- `camera` for camera access
- `hand_detection` for hand detection and landmarks
- `flutter_litert` for running the `.tflite` classifier

## Run the app

### Requirements

- Flutter SDK with a Dart version compatible with the constraint in `pubspec.yaml` (`^3.10.1`)
- A configured Firebase project with Email/Password Authentication and Cloud Firestore enabled
- Firebase configuration files for Android and iOS
- A device or emulator; camera recognition requires camera access

### Commands

```bash
flutter pub get
flutter run
```

Firebase configuration is stored in `lib/firebase_options.dart`, `android/app/google-services.json`, and `ios/Runner/GoogleService-Info.plist`. To connect a different Firebase project, regenerate or update these files and deploy suitable Firestore security rules. Camera permissions are declared in the Android and iOS project configuration.

Sign-in, profile, friends, gifts, and coin synchronization require access to Firebase. Hand detection and classification use models bundled with the app and run locally.

## Train the model

The `tools/train_asl_classifier.py` script extracts hand features, trains the classifier, and writes the model to `assets/model.tflite`. The image dataset is not included in this repository. Download the [Sign Language Dataset](https://www.kaggle.com/datasets/pramod722445/sign-language-dataset) and place its `ImagePro` directory in the project root. It must contain one subdirectory for each class from `A` to `Y`.

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -r tools/requirements-landmarks.txt
python tools/train_asl_classifier.py
```

On Windows, activate the environment with `.venv\Scripts\activate`. If `assets/hand_landmarker.task` is missing, the script downloads it. Training overwrites `assets/model.tflite` with the newly trained model.

## Testing

Run the unit, BLoC, and widget tests with:

```bash
flutter test
```

Run static analysis with:

```bash
flutter analyze
```

Run the level overview integration test on a configured device or emulator:

```bash
flutter test integration_test/level_overview_test.dart
```

Firebase Authentication and Cloud Firestore tests use the local emulators. Node.js, npm, and a Java JDK are required:

```bash
npm --prefix firebase_test install
npm --prefix firebase_test run test:emulator
```

These tests use the `demo-handlehero` emulator project ID and do not connect to the production Firebase project. Flutter tests use fake services where a real camera or external service is not required. Camera-based recognition should also be checked on a physical device.

## Project structure

```text
lib/
├── bloc/          # BLoCs, events, and states
├── data/          # Level catalog, services, and repositories
├── models/        # Data models
├── ui/            # Authentication, home, level, and exercise screens
├── utils/         # Helpers and custom painting
└── widgets/       # Shared UI components

assets/
├── images/        # App graphics and handshape images
└── model.tflite   # Handshape classifier

test/              # Unit, BLoC, and widget tests
integration_test/  # Device-level integration tests
tools/             # Classifier training script and requirements
firebase_test/     # Firebase Emulator tests
```

## Limitations and future work

- The classifier outputs classes A–Y. It does not recognize the movement of J or include a Z class.
- Recognition can be affected by poor lighting, hand occlusion, and camera angle.
- The local coin cache does not provide complete offline access to the balance; balance loading still depends on Firestore.
- The classifier and learning experience should be evaluated with more users and on different devices.
- Future work could add more learning content, improve accessibility, expand integration testing, and evaluate the model on a separate test dataset.

## License

This repository does not currently specify a public license. Add a license before redistributing the code or assets.

## Views
<img width="1080" height="2400" alt="image" src="https://github.com/user-attachments/assets/6845b5a2-39e0-422d-8537-77d7241a092f" />
<img width="1080" height="2400" alt="image" src="https://github.com/user-attachments/assets/568d13e4-09b3-42f2-a22b-6458b6813a17" />




