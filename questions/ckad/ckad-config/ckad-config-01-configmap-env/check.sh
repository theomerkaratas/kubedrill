source /questions/_shared/exam.sh
eq "ConfigMap has LOG_LEVEL" ckad-configmap-env configmap/app-config '{.data.LOG_LEVEL}' debug
eq "ConfigMap has REGION" ckad-configmap-env configmap/app-config '{.data.REGION}' eu-west
soon "The Pod is running" '[ "$(kubectl -n ckad-configmap-env get pod cfg-env -o jsonpath="{.status.phase}")" = Running ]'
soon "LOG_LEVEL is set in the container" 'kubectl -n ckad-configmap-env exec cfg-env -- env | grep -qx "LOG_LEVEL=debug"'
soon "REGION is set in the container" 'kubectl -n ckad-configmap-env exec cfg-env -- env | grep -qx "REGION=eu-west"'
soon "LEVEL is set in the container" 'kubectl -n ckad-configmap-env exec cfg-env -- env | grep -qx "LEVEL=debug"'
