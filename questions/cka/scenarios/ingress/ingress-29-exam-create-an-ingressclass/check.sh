source /questions/_shared/exam.sh
eq "Controller" default ingressclass/ix-internal '{.spec.controller}' example.com/internal-proxy
eq "The Ingress uses the class" ix-int ingress/wiki '{.spec.ingressClassName}' ix-internal
