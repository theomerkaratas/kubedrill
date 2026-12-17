source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
same() { [ "$(kubectl -n np29 get networkpolicy existing -o jsonpath='{.spec.ingress[0].from[0].namespaceSelector.matchLabels.team}')" = payments ]; }
check "The policy was not changed" same
check "job can reach api" allowed np29-pay/job np29/api 80
