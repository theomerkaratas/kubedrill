source /questions/_shared/exam.sh
fresh_ns kustomize-102
fresh_dir /course/kustomize/102
node_sh <<'SH'
mkdir /course/kustomize/102/app
kubectl create deployment web --image=nginx:1.25-alpine --dry-run=client -o yaml > /course/kustomize/102/app/deploy.yaml
printf 'namespace: kustomize-102\nresources:\n  - deploy.yaml\n' > /course/kustomize/102/app/kustomization.yaml
SH
