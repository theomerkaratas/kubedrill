source /questions/_shared/exam.sh
source /questions/_shared/netpol.sh
check "NetworkPolicy app-egress exists" exists ckad-netpol-egress app-egress
eq "It restricts egress" ckad-netpol-egress networkpolicy/app-egress '{.spec.policyTypes[*]}' Egress
check "app can reach db on 5432" allowed ckad-netpol-egress/app ckad-netpol-egress/db 5432
check "app cannot reach cache on 6379" blocked ckad-netpol-egress/app ckad-netpol-egress/cache 6379
like "DNS (port 53) is allowed" ckad-netpol-egress networkpolicy/app-egress '{.spec.egress[*].ports[*].port}' '53'
check "db is not restricted" allowed ckad-netpol-egress/db ckad-netpol-egress/cache 6379
