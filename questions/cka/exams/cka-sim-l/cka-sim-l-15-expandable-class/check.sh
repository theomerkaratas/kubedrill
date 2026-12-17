source /questions/_shared/exam.sh
S=storageclass/l-banana
eq "Provisioner" default $S '{.provisioner}' kubernetes.io/no-provisioner
eq "Binding mode" default $S '{.volumeBindingMode}' WaitForFirstConsumer
eq "Expansion is enabled" default $S '{.allowVolumeExpansion}' true
