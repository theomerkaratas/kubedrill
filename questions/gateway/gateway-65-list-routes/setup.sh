source /questions/_shared/exam.sh
fresh_ns gateway-65
fresh_dir /course/gateway/65
gateway_crds
for r in one:blue-gw two:green-gw three:blue-gw; do printf 'apiVersion: gateway.networking.k8s.io/v1\nkind: HTTPRoute\nmetadata: {name: %s, namespace: gateway-65}\nspec:\n  parentRefs: [{name: %s}]\n' ${r%%:*} ${r##*:} | kubectl apply -f -; done
