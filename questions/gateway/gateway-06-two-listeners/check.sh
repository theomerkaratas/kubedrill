source /questions/_shared/learn.sh
check "Listener public is on 80" is gw06 gateways.gateway.networking.k8s.io/web '{.spec.listeners[?(@.name=="public")].port}' '80'
check "Listener internal is on 8080" is gw06 gateways.gateway.networking.k8s.io/web '{.spec.listeners[?(@.name=="internal")].port}' '8080'
