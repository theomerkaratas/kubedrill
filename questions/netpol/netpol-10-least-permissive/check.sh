source /questions/_shared/netpol.sh
only() { [ "$(kubectl -n np-back get networkpolicy -o name | sort | xargs)" = "networkpolicy.networking.k8s.io/default-deny-ingress networkpolicy.networking.k8s.io/policy-2" ]; }
check "Exactly one of the prepared policies was added, the least permissive one" only
check "frontend in np-front can reach backend" allowed np-front/frontend np-back/backend 80
check "toolbox in np-front cannot reach backend" blocked np-front/toolbox np-back/backend 80
check "frontend in np-guest cannot reach backend" blocked np-guest/frontend np-back/backend 80
