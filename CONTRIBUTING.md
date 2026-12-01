# Contributing

## Before You Start
- Read the root `LICENSE` and `NOTICE` files. All contributions fall under MIT.
- Check open issues for the licensing audit — do not submit PRs that add
  new dependencies without listing their license in `NOTICE`.

## Code Style
- Dart 3.3+, Flutter 3.24+. Run `flutter analyze` before every push.
- One widget per file under `lib/widgets/`, one model per file under `lib/models/`.
- Every new `.dart` file gets the standard MIT header from `CONTRIBUTING`.

## AI-Assisted Contributions
- Disclose AI tooling used in the PR description.
- AI-generated code must be human-reviewed and tested before merge.
- No API keys, tokens, or credentials in any committed file.

## Pull Request Checklist
- [ ] `flutter analyze` passes with zero issues
- [ ] New dependencies added to `NOTICE` with license type
- [ ] MIT header present on all new files
- [ ] Tested on at least one Android device or emulator
