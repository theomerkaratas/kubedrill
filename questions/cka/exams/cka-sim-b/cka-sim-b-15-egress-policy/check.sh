source /questions/_shared/netpol.sh
check "NetworkPolicy np-worker exists" exists project-cobra np-worker
check "worker reaches mysql on 3306" allowed project-cobra/worker project-cobra/mysql 3306
check "worker reaches memcached on 11211" allowed project-cobra/worker project-cobra/memcached 11211
check "worker cannot reach mysql on 8200" blocked project-cobra/worker project-cobra/mysql 8200
check "worker cannot reach secrets-store on 8200" blocked project-cobra/worker project-cobra/secrets-store 8200
