source /questions/_shared/learn.sh
answer() { [ "$(on "$CONTROLPLANE" 'cat /course/sim-b/4/pods.txt' | sed 's|^pod/||' | tr -d '[:blank:]' | grep . | sort)" = "$(printf '%s\n' auth payments | sort)" ]; }
check "The file lists exactly the Pods that go last" answer
