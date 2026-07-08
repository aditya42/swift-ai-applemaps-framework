PROJECT_NAME=AppleMapsAITests
SCHEME=MapsUITests
SIMULATOR?=$(or $(SIMULATOR_NAME),iPhone 16)
DESTINATION=platform=iOS Simulator,name=$(SIMULATOR),OS=latest
RESULT_BUNDLE?=TestResults/$(SCHEME).xcresult

.PHONY: bootstrap open test-smoke test-full clean

bootstrap:
	@if ! command -v xcodegen >/dev/null 2>&1; then \
		echo "xcodegen is required. Install with: brew install xcodegen"; \
		exit 1; \
	fi
	xcodegen generate

open: bootstrap
	open $(PROJECT_NAME).xcodeproj

test-smoke: bootstrap
	mkdir -p TestResults
    rm -rf TestResults/MapsUITests.xcresult
	RUN_MAPS_NETWORK_TESTS=false AI_SCENARIO_TESTS=false xcodebuild test \
		-project $(PROJECT_NAME).xcodeproj \
		-scheme $(SCHEME) \
		-destination '$(DESTINATION)' \
		-resultBundlePath '$(RESULT_BUNDLE)'

test-full: bootstrap
	mkdir -p TestResults
    rm -rf TestResults/MapsUITests.xcresult
	RUN_MAPS_NETWORK_TESTS=$${RUN_MAPS_NETWORK_TESTS:-true} xcodebuild test \
		-project $(PROJECT_NAME).xcodeproj \
		-scheme $(SCHEME) \
		-destination '$(DESTINATION)' \
		-resultBundlePath '$(RESULT_BUNDLE)'

clean:
	rm -rf $(PROJECT_NAME).xcodeproj DerivedData build TestResults test-results *.xcresult
