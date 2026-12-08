#!/bin/sh
# Xcode Cloud runs this script after each xcodebuild action (STACK.md §3,
# Xcode Cloud). A nonzero exit fails the action.
set -eu

echo "ci_post_xcodebuild: scheme=${CI_XCODE_SCHEME:-} action=${CI_XCODEBUILD_ACTION:-} exit=${CI_XCODEBUILD_EXIT_CODE:-} results=${CI_RESULT_BUNDLE_PATH:-}"

# Only the action that runs the tests has test results.
if [ "${CI_XCODEBUILD_ACTION:-}" != "test-without-building" ]; then
    echo "ci_post_xcodebuild: no test count check in this action"
    exit 0
fi

# A failed xcodebuild already fails the action, so a nonzero integer exit code
# skips the count check. Any other value, also an unset or empty one, runs the
# count check.
case "${CI_XCODEBUILD_EXIT_CODE:-}" in
    '' | *[!0-9]*) ;;
    *[1-9]*)
        echo "ci_post_xcodebuild: xcodebuild failed, no test count check"
        exit 0
        ;;
esac

# This step holds only the ci_scripts folder, so the count script is in the
# folder of this script.
"$(dirname "$0")/check-test-count.sh" "${CI_RESULT_BUNDLE_PATH:-}"
