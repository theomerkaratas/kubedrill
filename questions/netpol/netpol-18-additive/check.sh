source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
same() { [ "$(kubectl -n np18 get networkpolicy existing -o jsonpath='{.spec.ingress[0].from[*].podSelector.matchLabels.app}')" = web ]; }
check "Policy existing was not edited" same
check "web can reach api on port 80" allowed np18/web np18/api 80
check "worker can reach api on port 80" allowed np18/worker np18/api 80
check "stranger cannot reach api on port 80" blocked np18/stranger np18/api 80
