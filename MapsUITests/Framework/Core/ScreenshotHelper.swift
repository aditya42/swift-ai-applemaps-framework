import XCTest

enum ScreenshotHelper {
    static func attachScreenshot(from app: XCUIApplication, name: String, lifetime: XCTAttachment.Lifetime = .keepAlways) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = lifetime
        XCTContext.runActivity(named: name) { activity in
            activity.add(attachment)
        }
    }

    static func attachDebugDescription(from app: XCUIApplication, name: String, lifetime: XCTAttachment.Lifetime = .keepAlways) {
        let attachment = XCTAttachment(string: app.debugDescription)
        attachment.name = name
        attachment.lifetime = lifetime
        XCTContext.runActivity(named: name) { activity in
            activity.add(attachment)
        }
    }
}
