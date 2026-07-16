# GBN RedactSift project structure

## Purpose

This project uses a lightweight, feature-first Flutter structure.

## Top-level source folders

### `lib/app`

Application-level configuration:

- Root application widget
- Theme
- Future routing configuration

### `lib/core`

Shared code that is not owned by one feature:

- Constants
- Reusable widgets
- Privacy and utility helpers added later

### `lib/features`

User-facing application features:

- App shell
- Text redaction
- Image redaction
- Settings
- About and support

## Planned additions

### `lib/l10n`

English (Australia) and Vietnamese localisation files.

### `lib/detection`

Local sensitive-information detection engine and recognisers.

### `lib/ocr`

Platform-specific OCR abstractions and implementations.

## Architecture rule

Feature code should remain inside its feature unless it is genuinely shared
by multiple features. Shared code belongs in `core`.