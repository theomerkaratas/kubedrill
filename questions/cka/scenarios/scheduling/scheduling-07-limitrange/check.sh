source /questions/_shared/learn.sh
check "LimitRange defaults sets a default limit of 200m" is sc07 limitrange/defaults '{.spec.limits[0].default.cpu}' 200m
check "Pod probe received a 50m request" is sc07 pod/probe '{.spec.containers[0].resources.requests.cpu}' 50m
check "Pod probe received a 200m limit" is sc07 pod/probe '{.spec.containers[0].resources.limits.cpu}' 200m
