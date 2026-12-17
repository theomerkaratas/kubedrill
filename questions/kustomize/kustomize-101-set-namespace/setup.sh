source /questions/_shared/exam.sh
fresh_ns kustomize-101
fresh_dir /course/kustomize/101
node_sh <<'SH'
mkdir /course/kustomize/101/app
kubectl create deployment kz-web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/101/app/deploy.yaml
printf 'resources:\n  - deploy.yaml\n' > /course/kustomize/101/app/kustomization.yaml
kubectl -n default delete deployment kz-web --ignore-not-found
SH
