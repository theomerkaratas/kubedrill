source /questions/_shared/exam.sh
R='{.spec.template.spec.containers[0].resources.requests'
eq "CPU request is 100m" team-cygnus deploy/quotes "$R.cpu}" 100m
eq "Memory request is 64Mi" team-cygnus deploy/quotes "$R.memory}" 64Mi
up "The Deployment is rolled out" team-cygnus deploy/quotes
soon "Service quotes has endpoints" 'kubectl -n team-cygnus get endpointslices -l kubernetes.io/service-name=quotes -o jsonpath="{.items[*].endpoints[*].addresses[0]}" | grep -q .'
eq "HPA targets the Deployment" team-cygnus hpa/quotes '{.spec.scaleTargetRef.name}' quotes
eq "Minimum 2" team-cygnus hpa/quotes '{.spec.minReplicas}' 2
eq "Maximum 6" team-cygnus hpa/quotes '{.spec.maxReplicas}' 6
eq "70% CPU" team-cygnus hpa/quotes '{.spec.metrics[0].resource.target.averageUtilization}' 70
