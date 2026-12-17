source /questions/_shared/exam.sh
eq "It is back on nginx:1.26-alpine" h-invoice deploy/invoice-web '{.spec.template.spec.containers[0].image}' nginx:1.26-alpine
check "The image is written to the file" file_is /course/sim-h/10/image.txt nginx:1.26-alpine
eq "5 replicas" h-invoice deploy/invoice-web '{.spec.replicas}' 5
soon "All 5 are ready" '[ "$(kubectl -n h-invoice get deploy invoice-web -o jsonpath="{.status.readyReplicas}")" = 5 ]'
