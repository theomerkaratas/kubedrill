source /questions/_shared/exam.sh
eq "1 replica" g-catalog deploy/catalog-web '{.spec.replicas}' 1
eq "It runs nginx:1.27-alpine" g-catalog deploy/catalog-web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
up "The rollout is complete" g-catalog deploy/catalog-web
run "nginx:1.26-alpine is in the rollout history" 'kubectl -n g-catalog get rs -o jsonpath="{.items[*].spec.template.spec.containers[0].image}" | grep -q "nginx:1.26-alpine"'
