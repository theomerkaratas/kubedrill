source /questions/_shared/exam.sh
eq "cka-worker has the taint" default node/cka-worker '{.spec.taints[?(/course/sim-f/7.key=="kubedrill.io/tier")].value}' critical
eq "with effect NoSchedule" default node/cka-worker '{.spec.taints[?(/course/sim-f/7.key=="kubedrill.io/tier")].effect}' NoSchedule
run "dev-cache is not on cka-worker" 'n=$(kubectl -n f-cache get pod dev-cache -o jsonpath="{.spec.nodeName}") && [ "$n" != cka-worker ]'
like "prod-cache tolerates the taint" f-cache pod/prod-cache '{.spec.tolerations[*].key}' 'kubedrill.io/tier'
soon "prod-cache is running on cka-worker" '[ "$(kubectl -n f-cache get pod prod-cache -o jsonpath="{.spec.nodeName} {.status.phase}")" = "cka-worker Running" ]'
