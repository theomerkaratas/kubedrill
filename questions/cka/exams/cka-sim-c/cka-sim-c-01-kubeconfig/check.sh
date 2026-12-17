source /questions/_shared/learn.sh
contexts() { [ "$(on "$CONTROLPLANE" 'sort /course/sim-c/1/contexts' | tr -d '[:blank:]')" = "$(printf '%s\n' stage@madrid prod@lisbon prod@madrid | sort)" ]; }
check "All three context names, one per line" contexts
check "The current context" file_is /course/sim-c/1/current-context prod@lisbon
check "The decoded client certificate" on "$CONTROLPLANE" "grep -qx 'lab-certificate-of-release-2288' '/course/sim-c/1/release-2288.crt'"
