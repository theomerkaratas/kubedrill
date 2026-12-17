source /questions/_shared/exam.sh
like "Required affinity on the label" sx-db deployment/replica '{.spec.template.spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].values}' 'ssd.*nvme|nvme.*ssd'
up "replica is running" sx-db deployment/replica
