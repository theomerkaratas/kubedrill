source /questions/_shared/constraint.sh
soon "db resolves from inside portal" 'kubectl -n crm exec deploy/portal -- nslookup db.crm.svc.cluster.local'
like "db points at postgres in crm-data" crm service/db '{.spec.externalName}' '^postgres\.crm-data\.svc'
frozen "Deployment portal was not touched" t15d deploy/portal crm "$SAME_SPEC"
frozen "Service postgres was not touched" t15s service/postgres crm-data '{.metadata.uid} {.spec}'
