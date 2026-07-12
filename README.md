# GBN RedactSift

**Clean before you share.**

GBN RedactSift is a privacy-first, cross-platform utility for detecting and redacting sensitive information from text and images before the content is shared with AI tools, online forums, or other people.

> The project is in early development. The current repository contains the initial Windows and Android Flutter application skeleton.

## Project goals

- Process user content locally where possible.
- Require no user account.
- Contain no advertising or behavioural tracking.
- Give users control over every detected item before redaction.
- Support English (Australia) and Vietnamese.
- Remain free to use.

## Planned capabilities

- Detect sensitive information in pasted text.
- Review, select, or remove individual findings.
- Replace findings with clear labels such as `[EMAIL]` and `[PHONE]`.
- Detect text in images using local OCR.
- Add or remove image-redaction regions manually.
- Export cleaned text and images without modifying the originals.

## Initial target platforms

- Windows
- Android

iOS and macOS support are planned for a later development phase.

## Privacy principles

GBN RedactSift is being designed around the following principles:

- Offline-first processing.
- No cloud backend in version 1.0.
- No storage of user content by GBN Apps.
- No advertising SDK.
- No user-content analytics.
- No cloud AI processing of original sensitive content.

## Current status

`v0.1.0` is under development.

The first milestone covers:

- Flutter project foundation.
- Windows and Android platform setup.
- Project architecture.
- English and Vietnamese localisation.
- Initial text-detection engine.
- Automated tests.

## Development setup

### Requirements

- Flutter stable channel
- Dart SDK included with Flutter
- Visual Studio with Desktop development with C++
- Android Studio and Android SDK

### Install dependencies

```bash
flutter pub get
```

### Check the project

```bash
dart format .
flutter analyze
flutter test
```

### Run on Windows

```bash
flutter run -d windows
```

Android run instructions will be added after the first emulator and physical-device tests are completed.

## Important limitation

GBN RedactSift may not detect every piece of sensitive information. Users must review all results before sharing cleaned content.

## Contributing

Contribution guidelines and issue templates will be added during the initial development phase.

Do not include real personal information, credentials, API keys, tokens, or unredacted private documents in issues, discussions, test files, or pull requests.

## Licence

The source code is licensed under the MIT License.

The MIT License applies to the source code only. It does not grant permission to use the names **GBN Apps**, **GBN RedactSift**, or their associated logos and brand assets.