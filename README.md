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