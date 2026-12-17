source /questions/_shared/exam.sh
S=storageclass/f-local-expand
eq "Provisioner is rancher.io/local-path" default $S '{.provisioner}' rancher.io/local-path
eq "Binding mode is WaitForFirstConsumer" default $S '{.volumeBindingMode}' WaitForFirstConsumer
eq "Volume expansion is enabled" default $S '{.allowVolumeExpansion}' true
