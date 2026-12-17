source /questions/_shared/learn.sh
check "The Pod requires the label" is nd09 pod/app '{.spec.nodeSelector.kubedrill\.io/disk}' 'fast'
check "It runs on cka-worker" is nd09 pod/app '{.spec.nodeName}' 'cka-worker'
