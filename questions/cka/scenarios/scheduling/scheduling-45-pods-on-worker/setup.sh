source /questions/_shared/exam.sh
fresh_ns scheduling-45
fresh_dir /course/scheduling/45
kubectl -n scheduling-45 run left --image=nginx:1.27-alpine --overrides='{"spec":{"nodeName":"cka-control-plane"}}'
kubectl -n scheduling-45 run right --image=nginx:1.27-alpine --overrides='{"spec":{"nodeName":"cka-worker"}}'
