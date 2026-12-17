source /questions/_shared/exam.sh
G=gateways.gateway.networking.k8s.io/club-gateway
L='{.spec.listeners[?(/course/sim-i/13.port==443)]'
eq "HTTPS listener on 443" i-club $G "$L.protocol}" HTTPS
eq "For club.kubedrill.localhost" i-club $G "$L.hostname}" club.kubedrill.localhost
eq "It uses Secret club-tls" i-club $G "$L.tls.certificateRefs[0].name}" club-tls
eq "GatewayClass is still traefik" i-club $G '{.spec.gatewayClassName}' traefik
