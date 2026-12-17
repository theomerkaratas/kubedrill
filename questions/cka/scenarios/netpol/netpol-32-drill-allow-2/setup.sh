source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel32
fresh_dir /course/drnel32
pod drnel32 app "app: app" 80
pod drnel32 db "app: db" 5432
pod drnel32 debug "app: debug" 80
wait_pods drnel32
