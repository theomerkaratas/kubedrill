source /questions/_shared/learn.sh
check "It selects kube-system by name" is np15 networkpolicy/from-system '{.spec.ingress[0].from[0].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' 'kube-system'
