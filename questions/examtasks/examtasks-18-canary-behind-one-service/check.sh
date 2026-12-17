source /questions/_shared/constraint.sh
eq "catalogue-v1 has 3 replicas" catalogue deploy/catalogue-v1 '{.spec.replicas}' 3
eq "catalogue-v2 has 1 replica" catalogue deploy/catalogue-v2 '{.spec.replicas}' 1
eq "catalogue-v2 runs nginx:1.29-alpine" catalogue deploy/catalogue-v2 '{.spec.template.spec.containers[0].image}' nginx:1.29-alpine
up "catalogue-v2 is running" catalogue deploy/catalogue-v2
soon "The Service has exactly 4 endpoints" '[ "$(kubectl -n catalogue get endpointslices -l kubernetes.io/service-name=catalogue -o jsonpath="{range .items[*].endpoints[?(@.conditions.ready==true)]}{.addresses[0]}{\"\\n\"}{end}" | grep -c .)" = 4 ]'
frozen "Service catalogue was not touched" t18s service/catalogue catalogue '{.metadata.uid} {.spec}'
frozen "The Pod template of catalogue-v1 is unchanged" t18d deploy/catalogue-v1 catalogue '{.metadata.uid} {.spec.template}'
