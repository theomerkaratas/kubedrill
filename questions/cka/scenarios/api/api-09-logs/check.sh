source /questions/_shared/learn.sh
ok() { on "$CONTROLPLANE" 'grep -Eq "processed 4711 orders" /course/api09/worker.log'; }
check "worker.log contains the Pod's output" ok
