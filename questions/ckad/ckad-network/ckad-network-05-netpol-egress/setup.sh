source /questions/_shared/exam.sh
fresh_ns ckad-netpol-egress
fresh_dir /course/ckad/netpol-egress
source /questions/_shared/netpol.sh
pod ckad-netpol-egress app "app: app" 8080
pod ckad-netpol-egress db "app: db" 5432
pod ckad-netpol-egress cache "app: cache" 6379
wait_pods ckad-netpol-egress
