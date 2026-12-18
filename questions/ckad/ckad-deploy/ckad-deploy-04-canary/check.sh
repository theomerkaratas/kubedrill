source /questions/_shared/exam.sh
eq "shop-canary has 1 replica" ckad-canary deploy/shop-canary '{.spec.replicas}' 1
eq "shop-canary uses nginx:1.27-alpine" ckad-canary deploy/shop-canary '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
like "Canary Pods carry the label of the Service" ckad-canary deploy/shop-canary '{.spec.template.metadata.labels}' '"app":"shop"'
like "Canary Pods are labelled track=canary" ckad-canary deploy/shop-canary '{.spec.template.metadata.labels}' '"track":"canary"'
eq "The Service is unchanged" ckad-canary svc/shop '{.spec.selector}' '{"app":"shop"}'
eq "shop-stable keeps 4 replicas" ckad-canary deploy/shop-stable '{.spec.replicas}' 4
soon "The Service has 5 endpoints" '[ "$(kubectl -n ckad-canary get endpointslices -l kubernetes.io/service-name=shop -o jsonpath="{.items[*].endpoints[*].targetRef.name}" | wc -w)" = 5 ]'
