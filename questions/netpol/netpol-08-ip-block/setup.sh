source /questions/_shared/netpol.sh
fresh_ns np-scan
pod np-scan crawler "app: crawler" 80
pod np-scan site "app: site" 80
pod np-scan secrets "app: secrets" 80
wait_pods np-scan
on "$CONTROLPLANE" 'rm -rf /course/np8'
kubectl -n np-scan get pod secrets -o jsonpath='{.status.podIP}' | put /course/np8/protected-ip
