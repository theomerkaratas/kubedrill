source /questions/_shared/exam.sh
S=storageclass/d-fast
eq "Provisioner is rancher.io/local-path" default $S '{.provisioner}' rancher.io/local-path
eq "Volumes are retained" default $S '{.reclaimPolicy}' Retain
eq "Binding waits for a consumer" default $S '{.volumeBindingMode}' WaitForFirstConsumer
eq "Claims can be expanded" default $S '{.allowVolumeExpansion}' true
run "It is not the default class" 'kubectl get sc d-fast >/dev/null && ! kubectl get sc d-fast -o yaml | grep -q "is-default-class: \"true\""'
