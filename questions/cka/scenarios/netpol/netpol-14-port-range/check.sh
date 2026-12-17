source /questions/_shared/learn.sh
check "From port 9000" is np14 networkpolicy/range '{.spec.ingress[0].ports[0].port}' '9000'
check "To port 9050" is np14 networkpolicy/range '{.spec.ingress[0].ports[0].endPort}' '9050'
