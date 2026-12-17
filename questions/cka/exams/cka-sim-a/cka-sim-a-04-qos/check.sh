source /questions/_shared/learn.sh
answer() { [ "$(on "$CONTROLPLANE" 'cat /course/sim-a/4/pods.txt' | sed 's|^pod/||' | tr -d '[:blank:]' | grep . | sort)" = "$(printf '%s\n' image-cache report-job thumbs | sort)" ]; }
check "The file lists exactly the Pods that go first" answer
