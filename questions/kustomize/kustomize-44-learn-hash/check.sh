source /questions/_shared/learn.sh
two() { [ "$(kubectl -n k44 get configmaps -o name | grep -c /theme-)" -ge 2 ]; }
check "There is an old and a new theme ConfigMap" two
check "The Deployment rolled out" kubectl -n k44 rollout status deployment/web --timeout=90s
green() { local cm; cm=$(kubectl -n k44 get deploy web -o jsonpath='{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}') && is k44 "configmap/$cm" '{.data.COLOR}' green; }
check "The Deployment now points at the ConfigMap with COLOR=green" green
