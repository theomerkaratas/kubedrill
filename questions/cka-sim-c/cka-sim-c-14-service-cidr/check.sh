source /questions/_shared/learn.sh
check "Pod crane-web exists" is project-crane pod/crane-web '{.spec.containers[0].image}' 'httpd:2-alpine'
range() { [ "$(kubectl get servicecidr extra-range -o jsonpath='{.spec.cidrs[0]}')" = '10.150.0.0/24' ]; }
check "ServiceCIDR extra-range has range 10.150.0.0/24" range
check "Service crane-svc has cluster IP 10.150.0.42" is project-crane service/crane-svc '{.spec.clusterIP}' '10.150.0.42'
endpoints() { kubectl -n project-crane get endpointslices -l kubernetes.io/service-name=crane-svc -o jsonpath='{.items[*].endpoints[*].targetRef.name}' | grep -qw 'crane-web'; }
check "The Service points at the Pod" endpoints
