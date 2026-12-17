source /questions/_shared/exam.sh
fresh_ns scheduling-43
kubectl -n scheduling-43 run cache --image=nginx:1.27-alpine --labels=app=cache
kubectl -n scheduling-43 wait --for=condition=Ready pod/cache --timeout=180s
