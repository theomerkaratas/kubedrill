source /questions/_shared/constraint.sh
source /questions/_shared/netpol.sh
check "app-egress exists" exists hard-ledger app-egress
soon "app reaches db by name on 5432" 'kubectl -n hard-ledger exec app -- wget -qO /dev/null -T 3 http://db:5432'
check "app cannot reach cache:6379" blocked hard-ledger/app hard-ledger/cache 6379
check "app cannot reach db:9000" blocked hard-ledger/app hard-ledger/db 9000
check "Other Pods are not restricted" allowed hard-ledger/cache hard-ledger/db 9000
