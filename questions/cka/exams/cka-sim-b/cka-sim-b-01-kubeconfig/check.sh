source /questions/_shared/learn.sh
contexts() { [ "$(on "$CONTROLPLANE" 'sort /course/sim-b/1/contexts' | tr -d '[:blank:]')" = "$(printf '%s\n' read@oslo admin@tallinn ci@oslo | sort)" ]; }
check "All three context names, one per line" contexts
check "The current context" file_is /course/sim-b/1/current-context admin@tallinn
check "The decoded client certificate" on "$CONTROLPLANE" "grep -qx 'lab-certificate-of-auditor-7730' '/course/sim-b/1/auditor-7730.crt'"
