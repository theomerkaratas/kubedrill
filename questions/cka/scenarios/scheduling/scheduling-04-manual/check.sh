source /questions/_shared/learn.sh
check "Pod orphan runs on cka-worker" is sc04 pod/orphan '{.spec.nodeName}' cka-worker
check "It is Ready" kubectl -n sc04 wait --for=condition=Ready pod/orphan --timeout=60s
check "schedulerName was not changed" is sc04 pod/orphan '{.spec.schedulerName}' nobody
