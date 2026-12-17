source /questions/_shared/learn.sh
gone() { ! kubectl -n edge-proxy-$1 get configmap external-scaler-config; }
out_of_config() { local out; out=$(kubectl kustomize /course/sim-a/5/edge-proxy/$1) && ! grep -q 'external-scaler-config' <<<"$out" && grep -q HorizontalPodAutoscaler <<<"$out"; }
for env in staging prod; do
  check "$env: ConfigMap is gone from the cluster" gone $env
  check "$env: the Kustomize config builds the HPA and no ConfigMap" out_of_config $env
  check "$env: HPA min is 2" is edge-proxy-$env hpa/edge-proxy '{.spec.minReplicas}' '2'
  check "$env: HPA targets 60% CPU" is edge-proxy-$env hpa/edge-proxy '{.spec.metrics[0].resource.target.averageUtilization}' '60'
done
check "staging: HPA max is 5" is edge-proxy-staging hpa/edge-proxy '{.spec.maxReplicas}' '5'
check "prod: HPA max is 8" is edge-proxy-prod hpa/edge-proxy '{.spec.maxReplicas}' '8'
