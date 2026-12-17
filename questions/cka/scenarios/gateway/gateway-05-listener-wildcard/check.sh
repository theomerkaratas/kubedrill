source /questions/_shared/learn.sh
check "The listener accepts *.apps.example.com" is gw05 gateways.gateway.networking.k8s.io/apps '{.spec.listeners[0].hostname}' '*.apps.example.com'
