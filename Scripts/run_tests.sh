#!/usr/bin/env bash
set -euo pipefail

PROJECT_NAME="AppleMapsAITests"
SCHEME="MapsUITests"
SIMULATOR_NAME="${SIMULATOR_NAME:-iPhone 16}"
RESULT_BUNDLE="${RESULT_BUNDLE:-TestResults/${SCHEME}.xcresult}"
DESTINATION="platform=iOS Simulator,name=${SIMULATOR_NAME},OS=latest"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "xcodegen is required. Install it with: brew install xcodegen"
  exit 1
fi

xcodegen generate
mkdir -p TestResults

xcodebuild test \
  -project "${PROJECT_NAME}.xcodeproj" \
  -scheme "${SCHEME}" \
  -destination "${DESTINATION}" \
  -resultBundlePath "${RESULT_BUNDLE}"
