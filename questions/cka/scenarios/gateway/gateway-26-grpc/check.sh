source /questions/_shared/learn.sh
check "Matches orders.OrderService" is gw26 grpcroutes.gateway.networking.k8s.io/orders '{.spec.rules[0].matches[0].method.service}' 'orders.OrderService'
check "Backend port is 50051" is gw26 grpcroutes.gateway.networking.k8s.io/orders '{.spec.rules[0].backendRefs[0].port}' '50051'
