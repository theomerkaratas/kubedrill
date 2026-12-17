source /questions/_shared/learn.sh
check "regcred is a registry Secret" is se10 secret/regcred '{.type}' 'kubernetes.io/dockerconfigjson'
check "The Pod uses it" is se10 pod/app '{.spec.imagePullSecrets[0].name}' 'regcred'
