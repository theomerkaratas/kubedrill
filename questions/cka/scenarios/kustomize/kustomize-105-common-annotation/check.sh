source /questions/_shared/exam.sh
eq "The ConfigMap carries it" kustomize-105 configmap/settings '{.metadata.annotations.team}' platform
