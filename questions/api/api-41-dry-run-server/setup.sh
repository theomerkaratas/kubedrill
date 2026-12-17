source /questions/_shared/exam.sh
fresh_ns api-41
fresh_dir /course/api/41
printf 'apiVersion: v1\nkind: Pod\nmetadata:\n  name: maybe\n  namespace: api-41\nspec:\n  containers:\n    - name: web\n      image: nginx:1.27-alpine\n' | put /course/api/41/pod.yaml
