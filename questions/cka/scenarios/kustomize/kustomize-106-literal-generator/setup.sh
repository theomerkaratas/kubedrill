source /questions/_shared/exam.sh
fresh_ns kustomize-106
fresh_dir /course/kustomize/106
node_sh <<'SH'
mkdir /course/kustomize/106/app
printf 'namespace: kustomize-106\n' > /course/kustomize/106/app/kustomization.yaml
SH
