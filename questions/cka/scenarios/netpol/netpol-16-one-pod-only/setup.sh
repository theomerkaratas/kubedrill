source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np16
fresh_dir /course/np16
pod np16 client "app: client" 80
pod np16 web "app: web" 80
pod np16 db "app: db" 80
wait_pods np16
