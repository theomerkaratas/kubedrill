source /questions/_shared/exam.sh
up "Deployment catalog is running" d-catalog deploy/catalog
eq "The Service selects the Pods" d-catalog svc/catalog '{.spec.selector.app}' catalog
soon "The Service answers on port 80" 'curl -sf -m 3 "http://$(kubectl -n d-catalog get svc catalog -o jsonpath="{.spec.clusterIP}"):80" | grep -qi nginx'
