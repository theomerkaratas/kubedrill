source /questions/_shared/exam.sh
eq "Weight 80" scheduling-36 deploy/soft '{.spec.template.spec.affinity.nodeAffinity.preferredDuringSchedulingIgnoredDuringExecution[0].weight}' 80
up "soft is ready" scheduling-36 deploy/soft
