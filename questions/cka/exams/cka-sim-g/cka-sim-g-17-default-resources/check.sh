source /questions/_shared/exam.sh
R='{.spec.containers[0].resources'
run "LimitRange defaults exists" 'kubectl -n g-sandbox get limitrange defaults'
eq "sample requests 100m CPU" g-sandbox pod/sample "$R.requests.cpu}" 100m
eq "sample requests 128Mi" g-sandbox pod/sample "$R.requests.memory}" 128Mi
eq "sample is limited to 500m CPU" g-sandbox pod/sample "$R.limits.cpu}" 500m
eq "sample is limited to 256Mi" g-sandbox pod/sample "$R.limits.memory}" 256Mi
