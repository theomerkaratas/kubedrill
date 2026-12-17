source /questions/_shared/learn.sh
check "It waits 30 seconds" is sc13 pod/app '{.spec.tolerations[?(@.key=="node.kubernetes.io/unreachable")].tolerationSeconds}' '30'
