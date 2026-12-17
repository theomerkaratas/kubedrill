source /questions/_shared/learn.sh
t1() { [ -n "$(kubectl get node cka-worker -l kubedrill.io/gpu=none -o name)" ]; }
check "The label is set" t1
