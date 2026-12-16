source /questions/_shared/learn.sh
check "ConfigMap blue-settings exists" kubectl -n k43 get configmap blue-settings
check "Deployment blue-web refers to blue-settings" is k43 deployment/blue-web '{.spec.template.spec.containers[0].envFrom[0].configMapRef.name}' blue-settings
check "ref.txt has the referenced name" file_is /course/k43/ref.txt blue-settings
check "deployment.yaml was not edited" on "$CONTROLPLANE" 'grep -q "name: settings" /course/k43/deployment.yaml'
