source /questions/_shared/exam.sh
fresh_ns px-dry
fresh_dir /course/api-32
node_sh <<'KUBEDRILL_SETUP'
printf 'apiVersion: v1\nkind: Pod\nmetadata:\n  name: cand-a\n  namespace: px-dry\nspec:\n  containers:\n    - name: c\n      image: nginx:1.27-alpine\n' > /course/api-32/a.yaml
printf 'apiVersion: v1\nkind: Pod\nmetadata:\n  name: cand-b\n  namespace: px-dry\nspec:\n  restartPolicy: Sometimes\n  containers:\n    - name: c\n      image: nginx:1.27-alpine\n' > /course/api-32/b.yaml
KUBEDRILL_SETUP
