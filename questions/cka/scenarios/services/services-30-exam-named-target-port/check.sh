source /questions/_shared/exam.sh
eq "targetPort is http" dx-api service/api '{.spec.ports[0].targetPort}' http
soon "It answers on 8080" 'kubectl -n dx-api exec deploy/api -- wget -qO- -T 3 http://api:8080 | grep -qi nginx'
