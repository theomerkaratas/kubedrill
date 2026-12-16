source /questions/_shared/netpol.sh
fresh_ns np-tiers
pod np-tiers web "tier: web" 80
pod np-tiers api "tier: api" 8080
pod np-tiers db "tier: db" 5432
wait_pods np-tiers
