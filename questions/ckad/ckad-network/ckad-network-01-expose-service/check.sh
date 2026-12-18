source /questions/_shared/exam.sh
eq "Service api is a ClusterIP Service" ckad-expose-service svc/api '{.spec.type}' ClusterIP
eq "Port is 8080" ckad-expose-service svc/api '{.spec.ports[0].port}' 8080
eq "targetPort is 80" ckad-expose-service svc/api '{.spec.ports[0].targetPort}' 80
soon "The Service has 2 endpoints" '[ "$(kubectl -n ckad-expose-service get endpointslices -l kubernetes.io/service-name=api -o jsonpath="{.items[*].endpoints[*].addresses[0]}" | wc -w)" = 2 ]'
soon "nginx answers on api:8080" 'kubectl -n ckad-expose-service exec client -- wget -q -O- -T 3 api:8080 | grep -q nginx'
