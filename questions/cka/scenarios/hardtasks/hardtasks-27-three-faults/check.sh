source /questions/_shared/exam.sh
up "front is ready" hardtasks-27 deploy/front
soon "The Service has an endpoint" 'kubectl -n hardtasks-27 get endpointslices -l kubernetes.io/service-name=front -o jsonpath="{.items[*].endpoints[*].addresses[0]}" | grep -q .'
