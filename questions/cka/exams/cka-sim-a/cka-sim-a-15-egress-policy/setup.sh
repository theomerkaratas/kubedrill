source /questions/_shared/netpol.sh
fresh_ns project-viper
pod project-viper orders 'app: orders' 8080
pod project-viper postgres 'app: postgres' 5432 7000
pod project-viper redis 'app: redis' 6379
pod project-viper billing 'app: billing' 7000
wait_pods project-viper
