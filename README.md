# Swift AI UI Test Framework for Apple Maps

A GitHub-ready **Swift + XCUITest** framework for automating Apple Maps UI flows on iOS simulators. It includes a Page Object style test architecture, deterministic JSON scenarios, optional AI-generated test scenarios, screenshots/attachments, simulator scripts, and GitHub Actions CI.

> This framework tests the Apple Maps system app using `XCUIApplication(bundleIdentifier: "com.apple.Maps")`. A small host app is included only to satisfy the Xcode UI test target structure.

## What is included

```text
swift-ai-apple-maps-ui-tests/
├── .github/workflows/xcode-ui-tests.yml
├── MapsUITestHost/                 # Minimal SwiftUI host app
├── MapsUITests/
│   ├── Framework/
│   │   ├── AI/                     # Optional OpenAI-compatible AI scenario generation
│   │   ├── Core/                   # Base test, config, waits, screenshots, permissions
│   │   └── Maps/                   # Apple Maps screen objects
│   ├── Resources/map_scenarios.json
│   └── Tests/                      # Smoke, search, route, AI scenario tests
├── Scripts/run_tests.sh
├── project.yml                     # XcodeGen project definition
├── Makefile
└── .env.example
```

## Tech stack

- Swift
- XCTest / XCUITest
- XcodeGen for reproducible `.xcodeproj` generation
- Optional OpenAI Responses API integration for generating additional Maps scenarios
- GitHub Actions on macOS runner

## Prerequisites

- macOS with Xcode installed
- Xcode command line tools selected
- Homebrew
- XcodeGen

```bash
xcode-select -p
brew install xcodegen
```

## Quick start

```bash
git clone <your-repo-url>
cd swift-ai-apple-maps-ui-tests
make bootstrap
make test-smoke
```

This generates `AppleMapsAITests.xcodeproj` and runs the default smoke suite.

## Running tests

### Smoke tests

Smoke tests launch Apple Maps and verify that a search entry point is available.

```bash
make test-smoke
```

### Full network-dependent Maps tests

Apple Maps search and routing rely on simulator/network state. Run these locally when the simulator has network access.

```bash
RUN_MAPS_NETWORK_TESTS=true make test-full
```

### AI-assisted scenario test

The AI test is skipped by default unless `AI_SCENARIO_TESTS=true` and `OPENAI_API_KEY` are present.

```bash
export OPENAI_API_KEY="sk-..."
export OPENAI_MODEL="gpt-5.5"
AI_SCENARIO_TESTS=true RUN_MAPS_NETWORK_TESTS=true make test-full
```

The AI layer asks the model to generate structured map scenarios such as destination searches and route validations. If no API key is configured, the framework falls back to static JSON scenarios.

## Useful environment variables

| Variable | Default | Purpose |
|---|---:|---|
| `SIMULATOR_NAME` | `iPhone 16` | Simulator used by scripts |
| `RUN_MAPS_NETWORK_TESTS` | `false` | Enables Apple Maps search/routing tests |
| `AI_SCENARIO_TESTS` | `false` | Enables live AI-generated scenario test |
| `OPENAI_API_KEY` | empty | API key for AI scenario generation |
| `OPENAI_MODEL` | `gpt-5.5` | Model name for AI scenario generation |
| `MAPS_BUNDLE_ID` | `com.apple.Maps` | Maps app bundle identifier |
| `TEST_LOCALE` | `en_US` | Used for test metadata and prompts |

## Example tests

- `AppleMapsSmokeTests`
  - Launches Apple Maps by bundle identifier
  - Handles first-run/location prompts
  - Verifies the Maps search entry point

- `AppleMapsSearchTests`
  - Loads deterministic search scenarios from JSON
  - Searches known destinations like Apple Park
  - Captures screenshots for reporting

- `AppleMapsRouteTests`
  - Searches a destination
  - Opens Directions/Routes affordance when available
  - Captures route preview evidence

- `AIMapScenarioTests`
  - Calls the AI scenario generator
  - Validates generated structured scenarios
  - Executes one generated search scenario when enabled

## Recommended GitHub repo settings

1. Push this folder to a new GitHub repository.
2. Keep `OPENAI_API_KEY` only in GitHub Actions secrets if you want AI tests in CI.
3. Do not enable full Apple Maps network tests as required PR gates until simulator reliability is proven.
4. Start with smoke CI as the required check.
5. Run `RUN_MAPS_NETWORK_TESTS=true` nightly or manually.

## Limitations and design notes

- Apple Maps is a system app, not your own app, so accessibility labels and first-run prompts can change by iOS version and locale.
- The framework uses resilient element lookup with multiple candidate labels instead of a single brittle selector.
- Full search/route tests are intentionally opt-in because Apple Maps results depend on network, region, location permissions, and simulator state.
- The included host app is not tested directly; it exists to make the Xcode UI test target stable and reproducible.

## Clean generated files

```bash
make clean
```

## License

MIT
