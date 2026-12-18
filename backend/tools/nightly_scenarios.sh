#!/usr/bin/env bash
# Starts a throwaway lab (lab_stack.sh) and runs nightly_scenarios.py against it. Arguments go to
# the Python script (--seed, --sample, --only, --budget-minutes, --report, --results).
#
# Run from the repository root:  bash backend/tools/nightly_scenarios.sh --only etcd-01-inspect
set -euo pipefail

cd "$(dirname "$0")/../.."

. backend/tools/lab_stack.sh
stack_start

say "Checking scenarios"
status=0
SMOKE_PROJECT="$PROJECT" python3 backend/tools/nightly_scenarios.py "$@" || status=$?
# A failing scenario is the result, not a reason to dump the logs of the lab.
[ "$status" -eq 0 ] || STACK_LOGS=0
exit "$status"
