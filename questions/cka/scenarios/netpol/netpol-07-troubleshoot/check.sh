source /questions/_shared/netpol.sh
label_is() { [ "$(kubectl -n np-orders get pod "$1" -o jsonpath='{.metadata.labels.app}')" = "$2" ]; }
untouched() { label_is api orders-api && label_is web orders-web && label_is debug debug; }
check "Pod labels were not changed" untouched
check "The default-deny-ingress policy is still in place" exists np-orders default-deny-ingress
check "web can reach api on port 8080" allowed np-orders/web np-orders/api 8080
check "debug cannot reach api" blocked np-orders/debug np-orders/api 8080
