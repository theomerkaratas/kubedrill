source /questions/_shared/exam.sh
fresh_ns kustomize-110
fresh_dir /course/kustomize/110
node_sh <<'SH'
mkdir /course/kustomize/110/app
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/110/app/deploy.yaml
printf 'apiVersion: apps/v1\nkind: Deployment\nmetadata:\n  name: wbe\nspec:\n  replicas: 2\n' > /course/kustomize/110/app/patch.yaml
printf 'namespace: kustomize-110\nresources:\n  - deploy.yaml\npatches:\n  - path: patch.yaml\n' > /course/kustomize/110/app/kustomization.yaml
SH
