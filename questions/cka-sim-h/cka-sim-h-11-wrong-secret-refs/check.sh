source /questions/_shared/exam.sh
soon "records-db is ready" '[ "$(kubectl -n h-records get deploy records-db -o jsonpath="{.status.readyReplicas}")" = 1 ]'
eq "All four variables are still there" h-records deploy/records-db '{.spec.template.spec.containers[0].env[*].name}' 'STORE_ROOT_PASSWORD STORE_NAME STORE_USER STORE_PASSWORD'
eq "STORE_USER reads the username" h-records deploy/records-db '{.spec.template.spec.containers[0].env[2].valueFrom.secretKeyRef.key}' username
eq "records-app is unmodified" h-records secret/records-app '{.data.username}' Y2xlcms=
