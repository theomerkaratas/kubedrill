source /questions/_shared/exam.sh
eq "Controller" default gatewayclasses.gateway.networking.k8s.io/gateway-56-gc '{.spec.controllerName}' kubedrill.io/gateway
