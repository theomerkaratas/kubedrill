source /questions/_shared/exam.sh
eq "Secret" ix-bank ingress/portal '{.spec.tls[0].secretName}' portal-tls
eq "Host" ix-bank ingress/portal '{.spec.tls[0].hosts[0]}' portal.example.com
