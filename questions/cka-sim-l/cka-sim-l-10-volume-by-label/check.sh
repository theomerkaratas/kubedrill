source /questions/_shared/exam.sh
V=pv/l-coconut-pv; C=pvc/coconut-claim
eq "Capacity 100Mi" default $V '{.spec.capacity.storage}' 100Mi
eq "hostPath /var/tmp/coconut" default $V '{.spec.hostPath.path}' /var/tmp/coconut
eq "Label storage-tier=gold" default $V '{.metadata.labels.storage-tier}' gold
like "Pinned to cka-worker" default $V '{.spec.nodeAffinity.required.nodeSelectorTerms[*].matchExpressions[*].values[*]}' cka-worker
eq "The claim selects by label" l-coconut $C '{.spec.selector.matchLabels.storage-tier}' gold
eq "The claim requests 50Mi" l-coconut $C '{.spec.resources.requests.storage}' 50Mi
eq "ReadWriteMany" l-coconut $C '{.spec.accessModes[0]}' ReadWriteMany
