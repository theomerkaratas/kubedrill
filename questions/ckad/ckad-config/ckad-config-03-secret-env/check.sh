source /questions/_shared/exam.sh
run "Secret holds username app" '[ "$(kubectl -n ckad-secret-env get secret db-creds -o jsonpath="{.data.username}" | base64 -d)" = app ]'
run "Secret holds the password" '[ "$(kubectl -n ckad-secret-env get secret db-creds -o jsonpath="{.data.password}" | base64 -d)" = "S3cret!" ]'
soon "DB_USER is set in the container" 'kubectl -n ckad-secret-env exec db-client -- env | grep -qx "DB_USER=app"'
soon "DB_PASS is set in the container" 'kubectl -n ckad-secret-env exec db-client -- env | grep -qx "DB_PASS=S3cret!"'
like "The values come from the Secret, not from the Pod spec" ckad-secret-env pod/db-client '{.spec.containers[0].env[*].valueFrom.secretKeyRef.name}' 'db-creds db-creds'
