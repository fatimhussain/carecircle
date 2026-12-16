# Learning log

## Week 1: Tooling and language catch-up

**Built**
- Public repo with an Xcode 27 project (Swift 6 mode, iOS 18 target) and a local `CoreKit` package.
- Domain types: `CareRecipient`, `Medication`, `DoseTime`, `DoseSchedule`, with a typed `ScheduleParseError`.
- A parser that turns "twice daily at 8:00 and 20:00" or "every 8 hours" into a `DoseSchedule`.
- Parameterized Swift Testing tests, swift-format, SwiftLint, a test plan, and CI on every pull request.

**Learned**
- Typed throws: `throws(ScheduleParseError)` lets callers switch over every error case.
- Swift Regex literals with typed captures, and `switch`/`if` as expressions.
- Result builders: how `buildBlock`, `buildOptional` and `buildArray` turn statements into a value.
- `some` vs `any`: one hidden concrete type vs a box that can hold different types.
- Macros like `#expect` and `@Observable` are code generated at compile time; Xcode can expand them.

**Hardest parts and how I fixed them**
- CI failed because new test targets defaulted to iOS 27.2 while the runner had Xcode 27.1. Fixed by setting every target to the app's deployment target.
- SwiftLint flagged my parser for cyclomatic complexity 12. Split it into small functions; the existing tests proved nothing broke.
- An Xcode SwiftLint build phase failed inside the script sandbox. Removed it, since CI and the command line already lint.
- A workflow saved by TextEdit as `.rtf` never ran. Now I create config files as plain text from Terminal.

**Would do differently**
- Add test targets when creating the project, and check each new target's settings straight away.

**Interview line**
"I parse free-text medication schedules with Swift Regex and typed errors. Every case is covered by
parameterized tests, and CI blocks any pull request that fails lint or tests."
