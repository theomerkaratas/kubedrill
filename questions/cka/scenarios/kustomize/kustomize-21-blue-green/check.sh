is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Deployment blue-shop exists" kubectl -n k-bluegreen get deployment blue-shop
check "Deployment green-shop exists" kubectl -n k-bluegreen get deployment green-shop
check "Service blue-shop only selects blue Pods" is k-bluegreen service/blue-shop '{.spec.selector.color}' blue
check "Service green-shop only selects green Pods" is k-bluegreen service/green-shop '{.spec.selector.color}' green
