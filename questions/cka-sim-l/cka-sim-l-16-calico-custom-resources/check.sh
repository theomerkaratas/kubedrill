source /questions/_shared/exam.sh
I=installations.operator.tigera.io/default
eq "CIDR is 10.214.0.0/16" default $I '{.spec.calicoNetwork.ipPools[0].cidr}' 10.214.0.0/16
eq "Encapsulation is VXLAN" default $I '{.spec.calicoNetwork.ipPools[0].encapsulation}' VXLAN
