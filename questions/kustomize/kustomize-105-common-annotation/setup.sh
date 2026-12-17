source /questions/_shared/exam.sh
fresh_ns kustomize-105
fresh_dir /course/kustomize/105
node_sh <<'SH'
mkdir /course/kustomize/105/app
kubectl create configmap settings --from-literal=a=1 --dry-run=client -o yaml > /course/kustomize/105/app/cm.yaml
printf 'namespace: kustomize-105\nresources:\n  - cm.yaml\n' > /course/kustomize/105/app/kustomization.yaml
SH
