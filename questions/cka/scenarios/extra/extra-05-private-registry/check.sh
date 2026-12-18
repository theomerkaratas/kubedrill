source /questions/_shared/exam.sh
eq "regcred is a docker-registry Secret" extra-reg secret/regcred '{.type}' kubernetes.io/dockerconfigjson
run "regcred holds the server and the user" 'kubectl -n extra-reg get secret regcred -o jsonpath="{.data.\.dockerconfigjson}" | base64 -d | grep -q "registry.kubedrill.test" && kubectl -n extra-reg get secret regcred -o jsonpath="{.data.\.dockerconfigjson}" | base64 -d | grep -q ci-bot'
eq "ServiceAccount builder uses regcred" extra-reg serviceaccount/builder '{.imagePullSecrets[*].name}' regcred
eq "builder-app runs as builder" extra-reg deployment/builder-app '{.spec.template.spec.serviceAccountName}' builder
run "The Deployment itself lists no pull secret" 'kubectl -n extra-reg get deployment builder-app >/dev/null && [ -z "$(kubectl -n extra-reg get deployment builder-app -o jsonpath="{.spec.template.spec.imagePullSecrets}")" ]'
soon "Its Pod got regcred from the ServiceAccount" '[ "$(kubectl -n extra-reg get pod -l app=builder-app -o jsonpath="{.items[0].spec.imagePullSecrets[0].name}")" = regcred ]'
