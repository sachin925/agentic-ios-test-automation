#!/usr/bin/env bash
# Run XCUITests with settings from config/project.env.
# Usage: scripts/run-ui-tests.sh [extra xcodebuild args, e.g. -only-testing:MyAppUITests/LoginTests]
# Prints the .xcresult bundle path on the last line.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG="${PROJECT_ENV:-$ROOT/config/project.env}"

if [[ ! -f "$CONFIG" ]]; then
  echo "error: $CONFIG not found. Copy config/project.env.example to config/project.env." >&2
  exit 2
fi
# shellcheck source=/dev/null
source "$CONFIG"

if [[ -n "${XCODE_WORKSPACE:-}" ]]; then
  CONTAINER=(-workspace "$XCODE_WORKSPACE")
elif [[ -n "${XCODE_PROJECT:-}" ]]; then
  CONTAINER=(-project "$XCODE_PROJECT")
else
  echo "error: set XCODE_WORKSPACE or XCODE_PROJECT in $CONFIG" >&2
  exit 2
fi

RESULTS_DIR="${RESULTS_DIR:-build/test-results}"
mkdir -p "$RESULTS_DIR"
BUNDLE="$RESULTS_DIR/$(date +%Y%m%d-%H%M%S).xcresult"

set +e
xcodebuild test \
  "${CONTAINER[@]}" \
  -scheme "$SCHEME" \
  -destination "$DESTINATION" \
  -resultBundlePath "$BUNDLE" \
  "$@" 2>&1 | tail -n 60
STATUS=${PIPESTATUS[0]}
set -e

echo "xcodebuild exit: $STATUS"
echo "$BUNDLE"
exit "$STATUS"
