source /questions/_shared/netpol.sh
fresh_ns np-shop
pod np-shop backend "app: backend" 80
pod np-shop frontend "app: frontend" 80
pod np-shop intruder "app: intruder" 80
wait_pods np-shop
default_deny np-shop
