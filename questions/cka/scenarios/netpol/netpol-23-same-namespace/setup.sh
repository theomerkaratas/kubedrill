source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np23
fresh_dir /course/np23
fresh_ns np23-ext
pod np23 web "app: web" 80
pod np23 client "app: client" 80
pod np23-ext outsider "app: outsider" 80
wait_pods np23 np23-ext
