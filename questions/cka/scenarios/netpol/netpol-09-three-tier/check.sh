source /questions/_shared/netpol.sh
check "web can reach api on 8080" allowed np-tiers/web np-tiers/api 8080
check "api can reach db on 5432" allowed np-tiers/api np-tiers/db 5432
check "web cannot reach db" blocked np-tiers/web np-tiers/db 5432
check "db cannot reach api" blocked np-tiers/db np-tiers/api 8080
check "web still accepts traffic from anywhere" allowed np-tiers/api np-tiers/web 80
