source /questions/_shared/exam.sh
eq "Type Egress" netpol-53 netpol/office-only '{.spec.policyTypes[*]}' Egress
eq "Only that range" netpol-53 netpol/office-only '{.spec.egress[*].to[*].ipBlock.cidr}' 172.31.40.0/24
