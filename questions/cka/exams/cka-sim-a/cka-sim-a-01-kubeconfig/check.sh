source /questions/_shared/learn.sh
contexts() { [ "$(on "$CONTROLPLANE" 'sort /course/sim-a/1/contexts' | tr -d '[:blank:]')" = "$(printf '%s\n' audit@frankfurt deploy@frankfurt ops@dublin | sort)" ]; }
check "All three context names, one per line" contexts
check "The current context" file_is /course/sim-a/1/current-context deploy@frankfurt
check "The decoded client certificate" on "$CONTROLPLANE" "grep -qx 'lab-certificate-of-deployer-0451' '/course/sim-a/1/deployer-0451.crt'"
