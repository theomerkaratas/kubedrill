source /questions/_shared/learn.sh
ok() { on "$CONTROLPLANE" 'grep -Eq "PodList" /course/api02/pods.json' && on "$CONTROLPLANE" 'grep -Eq "alpha" /course/api02/pods.json' && on "$CONTROLPLANE" 'grep -Eq "bravo" /course/api02/pods.json'; }
check "pods.json is the PodList with both Pods" ok
