import XCTest

final class MapsApp {
    let app: XCUIApplication

    init(bundleIdentifier: String = TestConfig.mapsBundleIdentifier) {
        self.app = XCUIApplication(bundleIdentifier: bundleIdentifier)
    }

    var search: SearchScreen {
        SearchScreen(app: app)
    }

    var placeDetails: PlaceDetailsScreen {
        PlaceDetailsScreen(app: app)
    }

    var routes: RouteScreen {
        RouteScreen(app: app)
    }

    func launch() {
        app.launch()
        _ = Waiter.waitUntil(timeout: TestConfig.defaultTimeout) {
            self.app.state == .runningForeground
        }
    }

    func activate() {
        app.activate()
    }

    func terminate() {
        if app.state != .notRunning {
            app.terminate()
        }
    }
}
