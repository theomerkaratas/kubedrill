source /questions/_shared/learn.sh
check "First hostname" is gw31 httproutes.gateway.networking.k8s.io/shop '{.spec.hostnames[0]}' 'shop.example.com'
check "Second hostname" is gw31 httproutes.gateway.networking.k8s.io/shop '{.spec.hostnames[1]}' 'shop.example.de'
