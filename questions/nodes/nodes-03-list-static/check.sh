source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(cat /course/nd03/static.txt)" = "$(printf "etcd.yaml\nkube-apiserver.yaml\nkube-controller-manager.yaml\nkube-scheduler.yaml")" ]'; }
check "static.txt has the four files" t
