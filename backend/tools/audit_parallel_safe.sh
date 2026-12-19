#!/usr/bin/env bash
# Starts a throwaway lab (lab_stack.sh) and runs audit_parallel_safe.py against it. Arguments go to the
# Python script (--sample, --seed, --exam, --only, --budget-minutes, --report, --results).
#
# Run from the repository root:  bash backend/tools/audit_parallel_safe.sh --sample 20
# Needs Docker, Go and Python 3. It builds the lab's images from this checkout and removes the project when
# it ends (SMOKE_KEEP=1 keeps it), so it does not touch a lab you use.
set -euo pipefail

cd "$(dirname "$0")/../.."

. backend/tools/lab_stack.sh
stack_start

say "Auditing the scenarios classified parallel safe"
status=0
SMOKE_PROJECT="$PROJECT" python3 backend/tools/audit_parallel_safe.py "$@" || status=$?
# A scenario that leaves something behind is the result, not a reason to dump the logs of the lab.
[ "$status" -eq 0 ] || STACK_LOGS=0
exit "$status"
