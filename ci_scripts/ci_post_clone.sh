#!/bin/sh
# Xcode Cloud runs this script after the clone, once for each action
# (STACK.md §3, Xcode Cloud). A nonzero exit fails the action.
set -eu

echo "ci_post_clone: scheme=${CI_XCODE_SCHEME:-} action=${CI_XCODEBUILD_ACTION:-}"

# The checks cover the whole repository, so one action is enough.
if [ "${CI_XCODEBUILD_ACTION:-}" != "build-for-testing" ]; then
    echo "ci_post_clone: no checks in this action"
    exit 0
fi

# The script location gives the repository.
cd "$(dirname "$0")/.."
make lint
make entitlements-source
