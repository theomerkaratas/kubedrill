source /questions/_shared/exam.sh
eq "Right type" config-37 secret/regcred '{.type}' kubernetes.io/dockerconfigjson
eq "Attached to default" config-37 sa/default '{.imagePullSecrets[0].name}' regcred
