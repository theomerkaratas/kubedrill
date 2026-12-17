source /questions/_shared/exam.sh
eq "Both listeners" gateway-61 gateways.gateway.networking.k8s.io/edge '{.spec.listeners[*].name}' 'http https'
eq "Certificate" gateway-61 gateways.gateway.networking.k8s.io/edge '{.spec.listeners[1].tls.certificateRefs[0].name}' edge-cert
