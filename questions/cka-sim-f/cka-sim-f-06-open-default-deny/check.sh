source /questions/_shared/exam.sh
N=netpol/allow-web-probe
run "default-deny is still there" 'kubectl -n f-web get netpol default-deny'
eq "It applies to the web-probe Pod only" f-web $N '{.spec.podSelector.matchLabels.app}' web-probe
eq "Port 80 is allowed" f-web $N '{.spec.ingress[*].ports[*].port}' 80
eq "Every source is allowed" f-web $N '{.spec.ingress[0].from}' ''
