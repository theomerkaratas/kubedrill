source /questions/_shared/learn.sh
check "It avoids app=noisy" is sc11 pod/app '{.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].labelSelector.matchLabels.app}' 'noisy'
check "Per node" is sc11 pod/app '{.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].topologyKey}' 'kubernetes.io/hostname'
