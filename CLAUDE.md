# Agentic iOS Test Automation

A reusable kit of Claude Code agents for iOS XCUITest. You copy it into an app repository, or add it as a git submodule there. It provides three agents:

| Agent | Input | Output | Edits Swift? |
|---|---|---|---|
| `ios-test-planner` | a feature or flow name | `specs/<feature>.md` | No |
| `ios-test-generator` | a spec file | `UITests/Screens/*`, `UITests/Tests/*` | Yes |
| `ios-test-healer` | a failing test id | fixes to that test or its screen objects | Yes (scoped) |

## Requirements (macOS only)
- Xcode with an iOS Simulator runtime installed.
- Node 18+ for XcodeBuildMCP (`.mcp.json`).
- `config/project.env`, copied from `config/project.env.example` and filled in.

Nothing here runs on Linux. `xcodebuild`, `xcrun` and the simulator are macOS-only.

## Ground rules for every agent
1. **Selectors.** Query by `accessibilityIdentifier` (`app.buttons["login.submit"]`). Use label text only as a last resort, and add a `// TODO(a11y-id): ...` comment when you do. Never tap by coordinates.
2. **Waits.** Use `waitForExistence(timeout:)` or the helpers in `UITests/Support/XCUIElement+Wait.swift`. `sleep`/`usleep`/`Thread.sleep` is forbidden.
3. **Structure.** Tests talk to screen objects (`UITests/Screens`). Screen objects own all queries. Tests own all assertions.
4. **State.** Launch the app through `LaunchConfig` (launch arguments and environment). Never rely on state left by a previous test.
5. **Run narrowly.** Use `scripts/run-ui-tests.sh -only-testing:<Target>/<Class>/<method>`. Don't run the whole suite inside an agent loop.
6. **Never weaken a test to make it pass.** Don't delete assertions, add `XCTSkip`, widen timeouts beyond 30s, or comment out steps. If the app is wrong, report a product bug.
7. **Identifier naming.** Use `<screen>.<element>` in lowerCamel, e.g. `login.emailField`, `cart.checkoutButton`.

## Layout
```
.claude/agents/          agent definitions
.mcp.json                XcodeBuildMCP server (simulator build/run/UI inspection)
config/project.env       scheme, project/workspace, destination, bundle id
specs/                   planner output (markdown test plans)
templates/UITests/       Swift support code to copy into the app's UI test target
scripts/                 run-ui-tests.sh, xcresult-summary.sh
```
