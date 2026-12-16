source /questions/_shared/learn.sh
check "Mounted at /etc/app.conf" is vo13 pod/app '{.spec.containers[0].volumeMounts[0].mountPath}' '/etc/app.conf'
check "Using subPath" is vo13 pod/app '{.spec.containers[0].volumeMounts[0].subPath}' 'app.conf'
