source /questions/_shared/exam.sh
eq "ConfigMap flags exists with the value" kustomize-106 configmap/flags '{.data.DARK_MODE}' on
