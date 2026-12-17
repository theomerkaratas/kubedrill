source /questions/_shared/exam.sh
check "palette-app is deployed in h-palette" deployed h-palette palette-app
eq "The Service is a NodePort" h-palette svc/palette-app '{.spec.type}' NodePort
eq "3 replicas" h-palette deploy/palette-app '{.spec.replicas}' 3
soon "3 Pods are ready" '[ "$(kubectl -n h-palette get deploy palette-app -o jsonpath="{.status.readyReplicas}")" = 3 ]'
run "Application version is 1.27.0" 'helm list -n h-palette -o json | grep -q ""app_version":"1.27.0""'
