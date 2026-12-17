source /questions/_shared/exam.sh
S=storageclass/kubedrill-local
eq "Provisioner is kubernetes.io/no-provisioner" default $S '{.provisioner}' kubernetes.io/no-provisioner
eq "Binding mode is WaitForFirstConsumer" default $S '{.volumeBindingMode}' WaitForFirstConsumer
eq "Volume expansion is enabled" default $S '{.allowVolumeExpansion}' true
eq "It is a default class" default $S '{.metadata.annotations.storageclass\.kubernetes\.io/is-default-class}' true
