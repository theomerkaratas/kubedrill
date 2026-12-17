source /questions/_shared/learn.sh
check "/etc/creds/password contains s3cr3t" [ "$(kubectl -n cf08 exec app -- cat /etc/creds/password)" = s3cr3t ]
check "defaultMode is 0400" is cf08 pod/app '{.spec.volumes[?(@.name=="creds")].secret.defaultMode}' 256
check "The mount is read-only" is cf08 pod/app '{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/creds")].readOnly}' true
