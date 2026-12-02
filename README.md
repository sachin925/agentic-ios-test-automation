# agentic-ios-test-automation

Claude Code agents for planning, generating and healing XCUITest suites.

```
ios-test-planner   → explores the app in the Simulator → specs/<feature>.md
ios-test-generator → spec → Swift screen objects + tests → runs only those tests
ios-test-healer    → failing test → classify root cause → fix test-side issues or report a product bug
```

## Setup (macOS)
1. Copy this kit into your app repo root, or add it as a submodule and symlink `.claude/agents`, `.mcp.json`, `scripts/` and `specs/`.
2. `cp config/project.env.example config/project.env` and fill it in.
3. Copy `templates/UITests/Support/*.swift` into your UI test target. The `Screens/` and `Tests/` files are examples only.
4. Make the app honour `-uiTesting` and `-resetState` launch arguments. See `LaunchConfig.swift`.
5. `chmod +x scripts/*.sh`
6. Start `claude` from the repo root and approve the XcodeBuildMCP server.

## Usage
```
> Use ios-test-planner to plan tests for the login flow
> Use ios-test-generator on specs/login.md
> Use ios-test-healer on MyAppUITests/LoginTests/test_LOGIN001_validCredentialsSignIn
```

## Known limits
- The kit is only as good as your accessibility identifiers. Fix gaps the planner reports before you generate at scale.
- Every agent loop costs build + simulator time (minutes). Keep runs scoped with `-only-testing`.
- The agents explore on the Simulator only. Run real-device coverage in CI separately.
- Generated code must be reviewed before merge, especially the assertions.

See `CLAUDE.md` for the rules every agent follows.
