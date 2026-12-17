source /questions/_shared/exam.sh
like "The variable comes from the Secret" examtasks-40 deploy/api '{.spec.template.spec.containers[0].env[?(@.name=="DB_PASS")].valueFrom.secretKeyRef.name}' '^db-login$'
soon "The Pod sees the value" '[ "$(kubectl -n examtasks-40 exec deploy/api -- printenv DB_PASS)" = s3cret-91 ]'
