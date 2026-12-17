source /questions/_shared/netpol.sh
fresh_ns project-cobra
pod project-cobra worker 'app: worker' 8080
pod project-cobra mysql 'app: mysql' 3306 8200
pod project-cobra memcached 'app: memcached' 11211
pod project-cobra secrets-store 'app: secrets-store' 8200
wait_pods project-cobra
