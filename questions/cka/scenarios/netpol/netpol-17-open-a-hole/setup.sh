source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np17
fresh_dir /course/np17
pod np17 client "app: client" 80
pod np17 web "app: web" 80
pod np17 db "app: db" 80
wait_pods np17
default_deny np17
