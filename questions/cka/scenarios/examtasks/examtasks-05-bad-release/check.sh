source /questions/_shared/constraint.sh
eq "web runs nginx:1.27-alpine again" storefront deploy/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
up "All replicas are updated and ready" storefront deploy/web
frozen "Same Deployment object, same replica count" t05 deploy/web storefront '{.metadata.uid} {.spec.replicas}'
