source /questions/_shared/learn.sh
check "The allowed network" is np13 networkpolicy/office '{.spec.ingress[0].from[0].ipBlock.cidr}' '192.168.0.0/16'
check "The excluded network" is np13 networkpolicy/office '{.spec.ingress[0].from[0].ipBlock.except[0]}' '192.168.66.0/24'
