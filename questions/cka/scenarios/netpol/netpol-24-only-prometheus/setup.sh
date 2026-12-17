source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np24
fresh_dir /course/np24
fresh_ns np24-mon
pod np24 api "app: api" 9100
pod np24-mon prom "app: prometheus" 80
pod np24-mon shell "app: shell" 80
wait_pods np24 np24-mon
