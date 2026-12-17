source /questions/_shared/netpol.sh
fresh_ns project-mamba
pod project-mamba api 'app: api' 8080
pod project-mamba mongo 'app: mongo' 27017 9000
pod project-mamba queue 'app: queue' 5672
pod project-mamba admin 'app: admin' 9000
wait_pods project-mamba
