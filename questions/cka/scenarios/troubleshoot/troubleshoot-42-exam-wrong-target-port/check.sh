source /questions/_shared/exam.sh
eq "targetPort is 80" tx-docs service/docs '{.spec.ports[0].targetPort}' 80
soon "The Service answers" 'kubectl -n tx-docs exec deploy/docs -- wget -qO- -T 3 http://docs | grep -qi nginx'
