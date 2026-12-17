source /questions/_shared/netpol.sh
check "NetworkPolicy np-orders exists" exists project-viper np-orders
check "orders reaches postgres on 5432" allowed project-viper/orders project-viper/postgres 5432
check "orders reaches redis on 6379" allowed project-viper/orders project-viper/redis 6379
check "orders cannot reach postgres on 7000" blocked project-viper/orders project-viper/postgres 7000
check "orders cannot reach billing on 7000" blocked project-viper/orders project-viper/billing 7000
