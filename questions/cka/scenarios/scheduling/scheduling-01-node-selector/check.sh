source /questions/_shared/learn.sh
check "cka-worker has the label" [ "$(kubectl get node cka-worker -o jsonpath='{.metadata.labels.kubedrill\.io/disk}')" = ssd ]
check "The Pod uses a nodeSelector for it" is sc01 pod/app '{.spec.nodeSelector.kubedrill\.io/disk}' ssd
check "The Pod is running on cka-worker" is sc01 pod/app '{.spec.nodeName}' cka-worker
