source /questions/_shared/exam.sh
eq "Selector is app=blog" ckad-fix-service svc/blog '{.spec.selector.app}' blog
eq "The Deployment is unchanged" ckad-fix-service deploy/blog '{.spec.template.metadata.labels.app}' blog
soon "The Service has 2 endpoints" '[ "$(kubectl -n ckad-fix-service get endpointslices -l kubernetes.io/service-name=blog -o jsonpath="{.items[*].endpoints[*].addresses[0]}" | wc -w)" = 2 ]'
soon "nginx answers on blog:80" 'kubectl -n ckad-fix-service exec client -- wget -q -O- -T 3 blog | grep -q nginx'
