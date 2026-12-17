source /questions/_shared/netpol.sh
fresh_ns np-data
fresh_ns np-checkout team=payments
fresh_ns np-marketing team=marketing
pod np-data db "app: db" 5432
pod np-data local "app: local" 80
pod np-checkout client "app: client" 80
pod np-marketing client "app: client" 80
wait_pods np-data np-checkout np-marketing
default_deny np-data
