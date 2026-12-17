source /questions/_shared/exam.sh
eq "Port" gx-bank gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].port}' 443
eq "Protocol" gx-bank gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].protocol}' HTTPS
eq "Hostname" gx-bank gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].hostname}' bank.example.com
eq "Certificate" gx-bank gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].tls.certificateRefs[0].name}' bank-tls
