source /questions/_shared/exam.sh
eq "Attached to public-gw" gateway-62 httproutes.gateway.networking.k8s.io/mail '{.spec.parentRefs[0].name}' public-gw
