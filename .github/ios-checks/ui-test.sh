#!/bin/bash
# Runs the tests that use an app in the simulator. Give it the project and the scheme.
# Tries again only if the simulator was too slow to answer. A test that found a real problem is never tried again.
set -uo pipefail
for attempt in 1 2 3; do
  rm -rf "$RUNNER_TEMP/result.xcresult"
  xcodebuild test -project "$1" -scheme "$2" -destination "platform=iOS Simulator,id=$DEVICE" \
    -resultBundlePath "$RUNNER_TEMP/result.xcresult" CODE_SIGNING_ALLOWED=NO 2>&1 | tee "$RUNNER_TEMP/test.log" | xcbeautify
  result=${PIPESTATUS[0]}
  [ "$result" = 0 ] && exit 0
  # Lines about failed tests, without the ones that only say that the simulator did not answer in time.
  real=$(grep -E "\.swift:[0-9]+: error: " "$RUNNER_TEMP/test.log" | grep -vc "Timed out while evaluating UI query")
  slow=$(grep -cE "failed to initialize for UI testing|Timed out while evaluating UI query" "$RUNNER_TEMP/test.log")
  { [ "$real" = 0 ] && [ "$slow" != 0 ]; } || exit "$result"
  echo "The simulator was too slow (try $attempt)"
  sleep 20
done
exit "$result"
