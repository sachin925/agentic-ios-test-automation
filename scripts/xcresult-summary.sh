#!/usr/bin/env bash
# Summarize an .xcresult bundle: overall result plus failing tests and their messages.
# Usage: scripts/xcresult-summary.sh path/to/bundle.xcresult
# Needs Xcode 16+ (the `xcresulttool get test-results` subcommands).
set -euo pipefail

BUNDLE="${1:?usage: $0 <bundle.xcresult>}"
[[ -d "$BUNDLE" ]] || { echo "error: $BUNDLE not found" >&2; exit 2; }

echo "== Summary =="
xcrun xcresulttool get test-results summary --path "$BUNDLE"

echo
echo "== Failing tests =="
if command -v jq >/dev/null 2>&1; then
  xcrun xcresulttool get test-results tests --path "$BUNDLE" | jq -r '
    def walk_nodes: ., (.children[]? | walk_nodes);
    .testNodes[] | walk_nodes
    | select(.nodeType == "Test Case" and .result == "Failed")
    | "- \(.nodeIdentifier // .name)\n" +
      ([.children[]? | select(.nodeType == "Failure Message") | "    \(.name)"] | join("\n"))
  '
else
  echo "(install jq for a filtered list; dumping raw JSON)"
  xcrun xcresulttool get test-results tests --path "$BUNDLE"
fi
