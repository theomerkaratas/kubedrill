source /questions/_shared/learn.sh
is_r() { is sc06 deployment/web "{.spec.template.spec.containers[0].resources.$1}" "$2"; }
check "CPU request is 100m" is_r requests.cpu 100m
check "Memory request is 64Mi" is_r requests.memory 64Mi
check "CPU limit is 250m" is_r limits.cpu 250m
check "Memory limit is 128Mi" is_r limits.memory 128Mi
