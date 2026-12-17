source /questions/_shared/constraint.sh
fresh_dir /course/hard/4
source /questions/_shared/netpol.sh
fresh_ns hard-ledger
pod hard-ledger app 'role: app' 8080
pod hard-ledger db 'role: db' 5432 9000
pod hard-ledger cache 'role: cache' 6379
kubectl -n hard-ledger expose pod db --port=5432 --target-port=5432
wait_pods hard-ledger
