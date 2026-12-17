source /questions/_shared/learn.sh
ok() { on "$CONTROLPLANE" 'grep -Eq "alpha" /course/api03/alpha.json' && on "$CONTROLPLANE" '! grep -Eq "bravo|PodList" /course/api03/alpha.json'; }
check "alpha.json is Pod alpha and nothing else" ok
