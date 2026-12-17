source /questions/_shared/learn.sh
gone() { ! kubectl -n checkout-$1 get configmap legacy-autoscaler; }
out_of_config() { local out; out=$(kubectl kustomize /course/sim-b/5/checkout/$1) && ! grep -q 'legacy-autoscaler' <<<"$out" && grep -q HorizontalPodAutoscaler <<<"$out"; }
for env in staging prod; do
  check "$env: ConfigMap is gone from the cluster" gone $env
  check "$env: the Kustomize config builds the HPA and no ConfigMap" out_of_config $env
  check "$env: HPA min is 3" is checkout-$env hpa/checkout '{.spec.minReplicas}' '3'
  check "$env: HPA targets 75% CPU" is checkout-$env hpa/checkout '{.spec.metrics[0].resource.target.averageUtilization}' '75'
done
check "staging: HPA max is 6" is checkout-staging hpa/checkout '{.spec.maxReplicas}' '6'
check "prod: HPA max is 10" is checkout-prod hpa/checkout '{.spec.maxReplicas}' '10'
