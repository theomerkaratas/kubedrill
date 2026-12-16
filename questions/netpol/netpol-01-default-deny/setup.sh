source /questions/_shared/netpol.sh
fresh_ns np-bank
fresh_ns np-bank-ext
pod np-bank api "app: api" 80
pod np-bank web "app: web" 80
pod np-bank-ext partner "app: partner" 80
wait_pods np-bank np-bank-ext
