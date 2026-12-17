source /questions/_shared/exam.sh
fresh_ns kustomize-104
fresh_dir /course/kustomize/104
node_sh <<'SH'
mkdir /course/kustomize/104/app
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/104/app/deploy.yaml
printf 'namespace: kustomize-104\nresources:\n  - deploy.yaml\n' > /course/kustomize/104/app/kustomization.yaml
SH
