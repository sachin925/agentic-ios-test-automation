import XCTest

/// EXAMPLE screen object. Replace the identifiers with your app's real ones.
struct LoginScreen: BaseScreen {
    let app: XCUIApplication

    var rootElement: XCUIElement { app.otherElements["login.root"] }
    var emailField: XCUIElement { app.textFields["login.emailField"] }
    var passwordField: XCUIElement { app.secureTextFields["login.passwordField"] }
    var submitButton: XCUIElement { app.buttons["login.submitButton"] }
    var errorLabel: XCUIElement { app.staticTexts["login.errorLabel"] }

    @discardableResult
    func enter(email: String, password: String) -> LoginScreen {
        emailField.clearAndType(email)
        passwordField.clearAndType(password)
        return self
    }

    /// Submit expecting success.
    func submit() -> HomeScreen {
        submitButton.tapWhenReady()
        return HomeScreen(app: app)
    }

    /// Submit expecting a validation or auth error; stays on this screen.
    func submitExpectingError() -> LoginScreen {
        submitButton.tapWhenReady()
        return self
    }
}

/// EXAMPLE destination screen.
struct HomeScreen: BaseScreen {
    let app: XCUIApplication
    var rootElement: XCUIElement { app.otherElements["home.root"] }
}
