source /questions/_shared/exam.sh
fresh_ns kustomize-108
fresh_dir /course/kustomize/108
node_sh <<'SH'
mkdir -p /course/kustomize/108/app/base /course/kustomize/108/app/overlays/prod
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/108/app/base/deploy.yaml
printf 'resources:\n  - deploy.yaml\n' > /course/kustomize/108/app/base/kustomization.yaml
printf 'namespace: kustomize-108\nnamePrefix: prod-\nresources:\n  - ../../base\n' > /course/kustomize/108/app/overlays/prod/kustomization.yaml
SH
