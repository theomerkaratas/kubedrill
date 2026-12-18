source /questions/_shared/exam.sh
eq "The Service selects the green version" ckad-blue-green svc/web '{.spec.selector.version}' green
soon "Only green Pods are endpoints" 'n=$(kubectl -n ckad-blue-green get endpointslices -l kubernetes.io/service-name=web -o jsonpath="{.items[*].endpoints[*].targetRef.name}"); [ -n "$n" ] && ! echo "$n" | grep -q blue && echo "$n" | grep -q green'
eq "web-blue still has 2 replicas" ckad-blue-green deploy/web-blue '{.spec.replicas}' 2
eq "web-green still has 2 replicas" ckad-blue-green deploy/web-green '{.spec.replicas}' 2
