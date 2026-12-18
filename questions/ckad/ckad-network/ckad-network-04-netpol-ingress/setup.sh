source /questions/_shared/exam.sh
fresh_ns ckad-netpol-ingress
fresh_dir /course/ckad/netpol-ingress
source /questions/_shared/netpol.sh
pod ckad-netpol-ingress db "app: db" 5432
pod ckad-netpol-ingress api "role: api" 8080
pod ckad-netpol-ingress other "role: other" 8080
wait_pods ckad-netpol-ingress
