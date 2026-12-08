#!/bin/sh
# Checks the result bundle of a test run: the result is Passed, the run has at
# least one test, and at least one test passed. `make test` and
# ci_scripts/ci_post_xcodebuild.sh call this script (STACK.md §3). The script
# is in ci_scripts/, because the Xcode Cloud step that runs the tests holds
# only that folder.
#
# Usage: ci_scripts/check-test-count.sh <path to the .xcresult bundle>
#
# Exit codes: 0 pass, 2 wrong usage, 3 no result bundle, 4 no readable
# summary, 5 a summary without a needed value or with a count that is not a
# non-negative integer, 6 a result that is not Passed,
# 7 zero tests, 8 zero passed tests, 9 no temporary file. In Xcode Cloud,
# the log bundle of the run holds the output (ci_post_xcodebuild.log).
set -eu

if [ "$#" -ne 1 ]; then
    echo "usage: $0 <path to the .xcresult bundle>" >&2
    exit 2
fi

bundle="$1"
if [ ! -d "$bundle" ]; then
    echo "error: the test result bundle is missing: $bundle" >&2
    exit 3
fi

# The summary goes to a temporary file, because the caller may have no build/
# folder.
if ! summary="$(mktemp "${TMPDIR:-/tmp}/test-summary.XXXXXX")"; then
    echo "error: cannot make a temporary file for the test summary" >&2
    exit 9
fi
trap 'rm -f "$summary"' EXIT

if ! xcrun xcresulttool get test-results summary --path "$bundle" --compact > "$summary"; then
    echo "error: cannot read the test summary of $bundle" >&2
    exit 4
fi

lacks_value() {
    echo "error: the test summary of $bundle lacks a needed value:" >&2
    cat "$summary" >&2
    exit 5
}

# A count must be an integer value. Without -expect integer, plutil prints the
# length of an array or a dictionary as the raw value.
if ! total="$(plutil -extract totalTestCount raw -expect integer -o - "$summary")" ||
    ! passed="$(plutil -extract passedTests raw -expect integer -o - "$summary")" ||
    ! result="$(plutil -extract result raw -o - "$summary")"; then
    lacks_value
fi

# A count must also be non-negative. The digit check also keeps the integer
# comparison below safe: an error in an if condition does not stop the script
# under set -e, and the script then exits 0.
for count in "$total" "$passed"; do
    case "$count" in
        '' | *[!0-9]*) lacks_value ;;
    esac
done

code=0
if [ "$result" != Passed ]; then
    code=6
elif [ "$total" -lt 1 ]; then
    code=7
elif [ "$passed" -lt 1 ]; then
    code=8
fi
if [ "$code" -ne 0 ]; then
    echo "error: the test run must pass at least one test, found: $result, $total tests, $passed passed" >&2
    exit "$code"
fi
echo "test: $result, $total tests, $passed passed"
