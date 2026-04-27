import XCTest

final class AILanguageTutorUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["--uitesting"]
        app.launch()
    }

    func testTabBarExists() {
        XCTAssertTrue(app.tabBars.firstMatch.exists)
    }

    func testVocabularyTabTap() {
        app.tabBars.buttons["Vocabulary"].tap()
        XCTAssertTrue(app.navigationBars.firstMatch.exists)
    }

    func testProgressTabTap() {
        app.tabBars.buttons["Progress"].tap()
        XCTAssertTrue(app.navigationBars["Progress"].exists)
    }

    func testSettingsTabTap() {
        app.tabBars.buttons["Settings"].tap()
        XCTAssertTrue(app.navigationBars["Settings"].exists)
    }

    func testLearnTabIsDefault() {
        XCTAssertTrue(app.tabBars.buttons["Learn"].isSelected)
    }
}
