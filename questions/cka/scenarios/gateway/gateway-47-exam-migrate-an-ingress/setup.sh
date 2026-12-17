source /questions/_shared/exam.sh
fresh_ns gx-shop
fresh_dir /course/gateway-47
gateway_crds
node_sh <<'KUBEDRILL_SETUP'
kubectl -n gx-shop create ingress shop --rule='shop.example.com/cart*=cart:8080' --rule='shop.example.com/*=web:80'
KUBEDRILL_SETUP
