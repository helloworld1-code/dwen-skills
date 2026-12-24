#!/bin/bash
# Runs the tests that use an app in the simulator. Give it the project and the scheme.
# Tries once more only if the simulator was too slow to start the tests. A failed test is never tried again.
set -uo pipefail
for attempt in 1 2 3; do
  rm -rf "$RUNNER_TEMP/result.xcresult"
  xcodebuild test -project "$1" -scheme "$2" -destination "platform=iOS Simulator,id=$DEVICE" \
    -resultBundlePath "$RUNNER_TEMP/result.xcresult" CODE_SIGNING_ALLOWED=NO 2>&1 | tee "$RUNNER_TEMP/test.log" | xcbeautify
  result=${PIPESTATUS[0]}
  [ "$result" = 0 ] && exit 0
  grep -q "failed to initialize for UI testing" "$RUNNER_TEMP/test.log" || exit "$result"
  echo "The simulator was too slow to start the tests (try $attempt)"
  sleep 20
done
exit "$result"
