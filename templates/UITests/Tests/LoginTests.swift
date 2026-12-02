import XCTest

/// EXAMPLE tests generated from specs/login.md. Shows the expected shape only.
final class LoginTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = LaunchConfig().resettingState().launch()
    }

    override func tearDown() {
        app = nil
        super.tearDown()
    }

    // LOGIN-001 (P0)
    func test_LOGIN001_validCredentialsSignIn() {
        let home = LoginScreen(app: app)
            .waitUntilVisible()
            .enter(email: "user@example.com", password: "correct-horse")
            .submit()

        XCTAssertTrue(home.rootElement.waitForExistence(timeout: 10),
                      "Home did not appear after valid login")
    }

    // LOGIN-002 (P1)
    func test_LOGIN002_emptyEmailShowsValidation() {
        let login = LoginScreen(app: app)
            .waitUntilVisible()
            .enter(email: "", password: "anything")
            .submitExpectingError()

        XCTAssertTrue(login.errorLabel.waitForExistence(timeout: 5))
        XCTAssertFalse(HomeScreen(app: app).isVisible)
    }
}
