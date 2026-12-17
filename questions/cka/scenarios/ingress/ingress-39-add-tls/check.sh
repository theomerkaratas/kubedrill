source /questions/_shared/exam.sh
eq "Secret" ingress-39 ingress/secure '{.spec.tls[0].secretName}' pay-tls
eq "Host" ingress-39 ingress/secure '{.spec.tls[0].hosts[0]}' pay.kubedrill.local
