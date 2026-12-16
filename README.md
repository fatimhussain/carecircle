# CareCircle

[![CI](https://github.com/fatimhussain/carecircle/actions/workflows/pr.yml/badge.svg)](https://github.com/fatimhussain/carecircle/actions/workflows/pr.yml)

A shared space for families caring for a parent or child: medicines, appointments,
vitals and a shared timeline, with on-device AI visit summaries.

> Work in progress, built week by week as an iOS 27 portfolio project.
> CareCircle is a coordination tool, not a medical device. It never suggests doses or diagnoses.

## Tech

Swift 6 · SwiftUI · iOS 18+ · Swift Testing · Swift Regex · GitHub Actions

## Project structure

| Folder | What it holds |
| --- | --- |
| `App/` | The Xcode project: app target, unit tests, UI tests, test plan |
| `Packages/CoreKit/` | Domain types and the dose schedule parser, with their own tests |
| `.github/workflows/` | CI: lint and test on every pull request |

## Status

- [x] Week 1: domain model, dose schedule parser, linting, CI
- [ ] Week 2: async networking core
- [ ] Week 3: Swift 6 strict concurrency and secure storage

## Run the tests

```bash
swift test --package-path Packages/CoreKit
```

Or open `App/CareCircle.xcodeproj` in Xcode 27 and press Cmd-U.

## License

MIT
