source /questions/_shared/learn.sh
check "The listener accepts shop.example.com" is gw04 gateways.gateway.networking.k8s.io/shop '{.spec.listeners[0].hostname}' 'shop.example.com'
check "It is on port 80" is gw04 gateways.gateway.networking.k8s.io/shop '{.spec.listeners[0].port}' '80'
