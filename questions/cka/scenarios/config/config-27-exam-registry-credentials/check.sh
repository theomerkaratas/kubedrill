source /questions/_shared/exam.sh
eq "Secret has the right type" cx-build secret/regcred '{.type}' kubernetes.io/dockerconfigjson
eq "The ServiceAccount uses it" cx-build serviceaccount/default '{.imagePullSecrets[0].name}' regcred
