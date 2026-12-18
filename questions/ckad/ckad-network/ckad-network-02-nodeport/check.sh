source /questions/_shared/exam.sh
eq "Type is NodePort" ckad-nodeport svc/site-np '{.spec.type}' NodePort
eq "Port is 80" ckad-nodeport svc/site-np '{.spec.ports[0].port}' 80
eq "nodePort is 30080" ckad-nodeport svc/site-np '{.spec.ports[0].nodePort}' 30080
soon "The Service has endpoints" '[ -n "$(kubectl -n ckad-nodeport get endpointslices -l kubernetes.io/service-name=site-np -o jsonpath="{.items[*].endpoints[*].addresses[0]}")" ]'
soon "nginx answers on port 30080 of a node" 'ip=$(kubectl get node -o jsonpath="{.items[1].status.addresses[?(@.type==\"InternalIP\")].address}"); kubectl -n ckad-nodeport exec client -- wget -q -O- -T 3 $ip:30080 | grep -q nginx'
