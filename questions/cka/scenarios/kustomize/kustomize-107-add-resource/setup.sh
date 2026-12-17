source /questions/_shared/exam.sh
fresh_ns kustomize-107
fresh_dir /course/kustomize/107
node_sh <<'SH'
mkdir /course/kustomize/107/app
kubectl create deployment web --image=nginx:1.27-alpine --dry-run=client -o yaml > /course/kustomize/107/app/deploy.yaml
kubectl create service clusterip web --tcp=80:80 --dry-run=client -o yaml > /course/kustomize/107/app/svc.yaml
printf 'namespace: kustomize-107\nresources:\n  - deploy.yaml\n' > /course/kustomize/107/app/kustomization.yaml
kubectl apply -k /course/kustomize/107/app
SH
