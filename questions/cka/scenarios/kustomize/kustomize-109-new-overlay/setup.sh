source /questions/_shared/exam.sh
fresh_ns kustomize-109
fresh_dir /course/kustomize/109
node_sh <<'SH'
mkdir -p /course/kustomize/109/app/base
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/109/app/base/deploy.yaml
printf 'resources:\n  - deploy.yaml\n' > /course/kustomize/109/app/base/kustomization.yaml
SH
