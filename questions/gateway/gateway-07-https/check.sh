source /questions/_shared/learn.sh
check "Protocol is HTTPS" is gw07 gateways.gateway.networking.k8s.io/secure '{.spec.listeners[0].protocol}' 'HTTPS'
check "Port is 443" is gw07 gateways.gateway.networking.k8s.io/secure '{.spec.listeners[0].port}' '443'
check "TLS mode is Terminate" is gw07 gateways.gateway.networking.k8s.io/secure '{.spec.listeners[0].tls.mode}' 'Terminate'
check "The certificate comes from site-tls" is gw07 gateways.gateway.networking.k8s.io/secure '{.spec.listeners[0].tls.certificateRefs[0].name}' 'site-tls'
