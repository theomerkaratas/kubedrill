source /questions/_shared/exam.sh
G=gateways.gateway.networking.k8s.io/public-gateway
L='{.spec.listeners[?(/course/sim-g/10.port==443)]'
eq "There is an HTTPS listener on 443" g-edge $G "$L.protocol}" HTTPS
eq "For kubedrill.localhost" g-edge $G "$L.hostname}" kubedrill.localhost
eq "It uses Secret kubedrill-tls" g-edge $G "$L.tls.certificateRefs[0].name}" kubedrill-tls
like "TLS is terminated at the Gateway" g-edge $G "$L.tls.mode}" '^(Terminate)?$'
