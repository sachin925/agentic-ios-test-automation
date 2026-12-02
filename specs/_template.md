# Test Plan: <Feature name>

- **App build / commit:** <version (build) or git sha>
- **Explored on:** <simulator model, iOS version>
- **Planner date:** <YYYY-MM-DD>

## Scope
What's covered and what's explicitly out of scope.

## Screens and identifiers
| Screen | Element | accessibilityIdentifier | Type | Notes |
|---|---|---|---|---|
| Login | Email field | `login.emailField` | textField | |

## Scenarios

### LOGIN-001 — Valid credentials sign in (P0)
- **Preconditions / launch args:** `-uiTesting -resetState`
- **Steps:**
  1. Type `user@example.com` into `login.emailField`
  2. Type `<valid password>` into `login.passwordField`
  3. Tap `login.submitButton`
- **Expected:** `home.root` exists within 10s

### LOGIN-002 — Empty email shows validation (P1)
- ...

## Accessibility gaps
| Screen | Element (label/type) | Suggested identifier |
|---|---|---|

## Blocked / not explored
- <screen or path>: <reason>
