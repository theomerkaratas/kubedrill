source /questions/_shared/exam.sh
eq "Weight 80" sx-batch deployment/nightly '{.spec.template.spec.affinity.nodeAffinity.preferredDuringSchedulingIgnoredDuringExecution[0].weight}' 80
eq "Prefers spot" sx-batch deployment/nightly '{.spec.template.spec.affinity.nodeAffinity.preferredDuringSchedulingIgnoredDuringExecution[0].preference.matchExpressions[0].values[0]}' spot
up "nightly is running" sx-batch deployment/nightly
