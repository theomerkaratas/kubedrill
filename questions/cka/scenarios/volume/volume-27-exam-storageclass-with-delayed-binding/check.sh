source /questions/_shared/exam.sh
eq "Waits for first consumer" default storageclass/vx-fast '{.volumeBindingMode}' WaitForFirstConsumer
eq "Retains volumes" default storageclass/vx-fast '{.reclaimPolicy}' Retain
eq "Not the default" default storageclass/vx-fast '{.metadata.annotations.storageclass\.kubernetes\.io/is-default-class}' ''
