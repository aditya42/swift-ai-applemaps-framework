# Architecture

## Layers

```text
Tests -> Maps Screen Objects -> Core Utilities -> XCUITest
              |
              +-> AI Scenario Generator -> OpenAI-compatible Responses API
```

## Core principles

1. **System app launch**: Apple Maps is launched with `XCUIApplication(bundleIdentifier: "com.apple.Maps")`.
2. **Stable tests first**: Smoke tests run by default; network-dependent search and routing tests are controlled by `RUN_MAPS_NETWORK_TESTS`.
3. **AI is additive**: Static JSON scenarios remain the source of deterministic coverage. AI-generated scenarios are optional and never required for baseline CI.
4. **Page Object style**: Tests call `maps.search`, `maps.placeDetails`, and `maps.routes` instead of placing selectors directly in test methods.
5. **Evidence capture**: Screenshots and UI debug descriptions are attached to `.xcresult` artifacts on failures.

## Suggested expansion

- Add region-specific JSON scenario files, for example `map_scenarios_us.json`, `map_scenarios_uk.json`, `map_scenarios_in.json`.
- Add test plans for smoke, nightly, and AI-generated coverage.
- Add a custom result parser to publish trend metrics from `.xcresult`.
- Add accessibility snapshot comparison for Apple Maps UI affordances.
