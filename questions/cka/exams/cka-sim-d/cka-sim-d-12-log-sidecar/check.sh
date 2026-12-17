source /questions/_shared/exam.sh
eq "The app container is unchanged" d-orders deploy/orders '{.spec.template.spec.containers[?(/course/sim-d/12.name=="app")].image}' busybox:1.36
like "There is an emptyDir volume" d-orders deploy/orders '{.spec.template.spec.volumes[*].emptyDir}' '.'
soon "Container logs prints the application log" 'kubectl -n d-orders logs deploy/orders -c logs | grep -q "order received"'
