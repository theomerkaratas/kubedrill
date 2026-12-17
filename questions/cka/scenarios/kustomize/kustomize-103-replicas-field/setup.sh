source /questions/_shared/exam.sh
fresh_ns kustomize-103
fresh_dir /course/kustomize/103
node_sh <<'SH'
mkdir /course/kustomize/103/app
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/103/app/deploy.yaml
printf 'namespace: kustomize-103\nresources:\n  - deploy.yaml\n' > /course/kustomize/103/app/kustomization.yaml
SH
