source /questions/_shared/exam.sh
eq "Controller" default ingressclass/ingress-41-edge '{.spec.controller}' kubedrill.io/edge
eq "The Ingress uses it" ingress-41 ingress/edge '{.spec.ingressClassName}' ingress-41-edge
