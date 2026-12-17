source /questions/_shared/exam.sh
eq "Selector matches the Pods" tx-store service/store '{.spec.selector.app}' store
soon "The Service has a ready endpoint" 'kubectl -n tx-store get endpointslices -l kubernetes.io/service-name=store -o jsonpath="{.items[*].endpoints[*].conditions.ready}" | grep -q true'
