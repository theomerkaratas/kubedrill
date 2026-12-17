source /questions/_shared/learn.sh
check "The container requests 100m CPU" is wl08 deployment/web '{.spec.template.spec.containers[0].resources.requests.cpu}' 100m
check "minReplicas is 2" is wl08 hpa/web '{.spec.minReplicas}' 2
check "maxReplicas is 6" is wl08 hpa/web '{.spec.maxReplicas}' 6
check "Target CPU is 70%" is wl08 hpa/web '{.spec.metrics[0].resource.target.averageUtilization}' 70
