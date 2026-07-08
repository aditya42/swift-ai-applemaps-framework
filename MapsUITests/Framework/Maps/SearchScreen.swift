import XCTest

final class SearchScreen {
    private let app: XCUIApplication

    init(app: XCUIApplication) {
        self.app = app
    }

    private var searchEntryCandidates: [XCUIElement] {
        [
            app.searchFields["Search Maps"],
            app.textFields["Search Maps"],
            app.buttons["Search Maps"],
            app.buttons["Search"],
            app.searchFields.firstMatch,
            app.textFields.firstMatch
        ]
    }

    private var resultCandidates: [XCUIElement] {
        [
            app.tables.cells.firstMatch,
            app.collectionViews.cells.firstMatch,
            app.scrollViews.otherElements.firstMatch,
            app.staticTexts.firstMatch
        ]
    }

    func assertSearchEntryPointVisible(file: StaticString = #filePath, line: UInt = #line) {
        _ = Waiter.waitForAny(
            searchEntryCandidates,
            timeout: TestConfig.longTimeout,
            message: "Apple Maps search entry point was not visible.",
            file: file,
            line: line
        )
    }

    func openSearch(file: StaticString = #filePath, line: UInt = #line) {
        let entry = Waiter.waitForAny(
            searchEntryCandidates,
            timeout: TestConfig.longTimeout,
            message: "Unable to find Apple Maps search entry point.",
            file: file,
            line: line
        )
        entry.tap()
    }

    func search(for query: String, file: StaticString = #filePath, line: UInt = #line) {
        openSearch(file: file, line: line)

        let input = Waiter.waitForAny(
            [app.searchFields.firstMatch, app.textFields.firstMatch],
            timeout: TestConfig.defaultTimeout,
            message: "Unable to find active Apple Maps search input.",
            file: file,
            line: line
        )

        input.clearAndTypeText(query)
        submitSearch()
    }

    func assertSearchResultsVisible(file: StaticString = #filePath, line: UInt = #line) {
        _ = Waiter.waitForAny(
            resultCandidates,
            timeout: TestConfig.longTimeout,
            message: "Apple Maps did not show search results.",
            file: file,
            line: line
        )
    }

    func openFirstResult(file: StaticString = #filePath, line: UInt = #line) {
        let result = Waiter.waitForAny(
            [app.tables.cells.firstMatch, app.collectionViews.cells.firstMatch],
            timeout: TestConfig.longTimeout,
            message: "Unable to find a tappable Apple Maps search result.",
            file: file,
            line: line
        )
        result.tap()
    }

    private func submitSearch() {
        let keyboardSearch = app.keyboards.buttons["Search"]
        let keyboardReturn = app.keyboards.buttons["return"]
        let keyboardGo = app.keyboards.buttons["Go"]

        if keyboardSearch.exists {
            keyboardSearch.tap()
        } else if keyboardGo.exists {
            keyboardGo.tap()
        } else if keyboardReturn.exists {
            keyboardReturn.tap()
        } else {
            app.typeText("\n")
        }
    }
}
