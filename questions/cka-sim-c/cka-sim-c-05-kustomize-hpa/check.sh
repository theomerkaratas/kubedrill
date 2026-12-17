source /questions/_shared/learn.sh
gone() { ! kubectl -n catalog-$1 get configmap scaling-schedule; }
out_of_config() { local out; out=$(kubectl kustomize /course/sim-c/5/catalog/$1) && ! grep -q 'scaling-schedule' <<<"$out" && grep -q HorizontalPodAutoscaler <<<"$out"; }
for env in staging prod; do
  check "$env: ConfigMap is gone from the cluster" gone $env
  check "$env: the Kustomize config builds the HPA and no ConfigMap" out_of_config $env
  check "$env: HPA min is 1" is catalog-$env hpa/catalog '{.spec.minReplicas}' '1'
  check "$env: HPA targets 80% CPU" is catalog-$env hpa/catalog '{.spec.metrics[0].resource.target.averageUtilization}' '80'
done
check "staging: HPA max is 3" is catalog-staging hpa/catalog '{.spec.maxReplicas}' '3'
check "prod: HPA max is 7" is catalog-prod hpa/catalog '{.spec.maxReplicas}' '7'
