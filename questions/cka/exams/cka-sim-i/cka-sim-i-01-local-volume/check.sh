source /questions/_shared/exam.sh
S=storageclass/i-citrus-local; V=pv/i-citrus-pv; C=pvc/citrus-claim
eq "Provisioner is no-provisioner" default $S '{.provisioner}' kubernetes.io/no-provisioner
eq "Binding mode is WaitForFirstConsumer" default $S '{.volumeBindingMode}' WaitForFirstConsumer
eq "Capacity is 180Mi" default $V '{.spec.capacity.storage}' 180Mi
eq "Reclaim policy is Retain" default $V '{.spec.persistentVolumeReclaimPolicy}' Retain
eq "Local path" default $V '{.spec.local.path}' /var/tmp/citrus-data
like "Pinned to cka-control-plane" default $V '{.spec.nodeAffinity.required.nodeSelectorTerms[*].matchExpressions[*].values[*]}' cka-control-plane
eq "The claim requests 140Mi" i-citrus $C '{.spec.resources.requests.storage}' 140Mi
eq "The claim is for i-citrus-pv" i-citrus $C '{.spec.volumeName}' i-citrus-pv
