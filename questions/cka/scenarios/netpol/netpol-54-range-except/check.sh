source /questions/_shared/exam.sh
eq "The range" netpol-54 netpol/partners '{.spec.ingress[0].from[0].ipBlock.cidr}' 10.50.0.0/16
eq "The exception" netpol-54 netpol/partners '{.spec.ingress[0].from[0].ipBlock.except[0]}' 10.50.9.9/32
