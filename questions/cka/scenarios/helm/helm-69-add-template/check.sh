source /questions/_shared/learn.sh
mine() { helm get manifest app -n hz69 | grep -q "name: app-runner"; }
check "ServiceAccount app-runner exists" kubectl -n hz69 get serviceaccount app-runner
check "It is part of the release" mine
