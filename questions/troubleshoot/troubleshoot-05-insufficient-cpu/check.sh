source /questions/_shared/troubleshoot.sh
check "The CPU request is 100m" is ts-video deployment/encoder '{.spec.template.spec.containers[0].resources.requests.cpu}' 100m
check "Deployment encoder is running" rolled_out ts-video encoder
