source /questions/_shared/exam.sh
S=storageclass/local-retain
eq "Reclaim policy is Retain" default $S '{.reclaimPolicy}' Retain
eq "Binding mode is WaitForFirstConsumer" default $S '{.volumeBindingMode}' WaitForFirstConsumer
run "It is not the default class" 'kubectl get sc local-retain >/dev/null && ! kubectl get sc local-retain -o yaml | grep -q "is-default-class: \"true\""'
eq "Claim uploads is bound" team-aquila pvc/uploads '{.status.phase}' Bound
eq "It uses the new class" team-aquila pvc/uploads '{.spec.storageClassName}' local-retain
eq "The claim is mounted at /var/uploads" team-aquila deploy/uploader '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /var/uploads
up "Deployment uploader is running" team-aquila deploy/uploader
