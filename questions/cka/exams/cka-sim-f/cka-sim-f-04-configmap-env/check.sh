source /questions/_shared/exam.sh
ref() { local v; v=$(kubectl -n f-shop get deploy shop-web -o jsonpath="{.spec.template.spec.containers[0].env[?(/course/sim-f/4.name==\"$1\")].valueFrom.configMapKeyRef.name}{.spec.template.spec.containers[0].envFrom[*].configMapRef.name}") && [ "$v" = shop-settings ]; }
eq "APP_MODE is production" f-shop configmap/shop-settings '{.data.APP_MODE}' production
eq "LOG_VERBOSITY is info" f-shop configmap/shop-settings '{.data.LOG_VERBOSITY}' info
check "APP_MODE comes from the ConfigMap" ref APP_MODE
check "LOG_VERBOSITY comes from the ConfigMap" ref LOG_VERBOSITY
