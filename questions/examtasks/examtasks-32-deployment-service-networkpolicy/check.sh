source /questions/_shared/exam.sh
N=netpol/orders-ingress
up "Deployment orders is running" team-phoenix deploy/orders
eq "Service orders is on port 80" team-phoenix svc/orders '{.spec.ports[0].port}' 80
eq "The policy applies to app=orders" team-phoenix $N '{.spec.podSelector.matchLabels.app}' orders
eq "There is exactly one allowed source" team-phoenix $N '{.spec.ingress[*].from[*].namespaceSelector.matchLabels.kubernetes\.io/metadata\.name}' team-phoenix-web
eq "No other source is allowed" team-phoenix $N '{.spec.ingress[*].from[*].ipBlock.cidr}{.spec.ingress[1]}' ''
eq "Only port 80" team-phoenix $N '{.spec.ingress[*].ports[*].port}' 80
