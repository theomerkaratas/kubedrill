source /questions/_shared/learn.sh
check "DB_PASSWORD is s3cr3t inside the container" [ "$(kubectl -n cf07 exec app -- printenv DB_PASSWORD)" = s3cr3t ]
check "It comes from the Secret" is cf07 pod/app '{.spec.containers[0].env[0].valueFrom.secretKeyRef.name}' db
