source /questions/_shared/troubleshoot.sh
untouched() { [ "$(kubectl -n ts-pay get secret gateway-creds -o jsonpath='{.data}')" = '{"api-key":"cGtfbGl2ZV9kZW1v"}' ]; }
check "Secret gateway-creds was not modified" untouched
check "The Deployment reads key api-key" is ts-pay deployment/gateway '{.spec.template.spec.containers[0].env[0].valueFrom.secretKeyRef.key}' api-key
check "Deployment gateway is running" rolled_out ts-pay gateway
