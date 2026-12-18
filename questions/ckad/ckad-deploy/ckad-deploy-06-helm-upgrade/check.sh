source /questions/_shared/exam.sh
eq "The Deployment has 3 replicas" ckad-helm-upgrade deploy/shop-hello '{.spec.replicas}' 3
eq "The ConfigMap says sale" ckad-helm-upgrade configmap/shop-hello '{.data.message}' sale
check "The release is deployed" deployed ckad-helm-upgrade shop
run "revision.txt has the current revision" 'file=$(cat /course/ckad/helm-upgrade/revision.txt | tr -d "[:space:]"); [ "$file" = "$(helm list -n ckad-helm-upgrade --filter "^shop$" | awk "NR==2{print \$3}")" ] && [ "$file" -ge 2 ]'
