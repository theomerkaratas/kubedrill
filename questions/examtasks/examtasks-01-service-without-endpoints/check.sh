source /questions/_shared/constraint.sh
soon "Service checkout has ready endpoints" 'kubectl -n shop-checkout get endpointslices -l kubernetes.io/service-name=checkout -o jsonpath="{.items[*].endpoints[*].addresses[*]}" | grep -q .'
frozen "Deployment checkout was not touched" t01 deploy/checkout shop-checkout "$SAME_SPEC"
