source /questions/_shared/exam.sh
eq "From app=proxy" netpol-52 netpol/web-ports '{.spec.ingress[0].from[0].podSelector.matchLabels.app}' proxy
eq "Ports 80 and 443" netpol-52 netpol/web-ports '{.spec.ingress[0].ports[*].port}' '80 443'
