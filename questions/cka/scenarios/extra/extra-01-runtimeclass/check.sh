source /questions/_shared/exam.sh
eq "RuntimeClass fast uses the runc handler" default runtimeclass/fast '{.handler}' runc
eq "RuntimeClass fast selects nodes labelled disk=ssd" default runtimeclass/fast '{.scheduling.nodeSelector.kubedrill\.io/disk}' ssd
eq "Node cka-worker carries the label" default node/cka-worker '{.metadata.labels.kubedrill\.io/disk}' ssd
eq "Pod batch-runner uses the RuntimeClass" extra-rc pod/batch-runner '{.spec.runtimeClassName}' fast
eq "Pod batch-runner is running" extra-rc pod/batch-runner '{.status.phase}' Running
eq "Pod batch-runner runs on cka-worker" extra-rc pod/batch-runner '{.spec.nodeName}' cka-worker
