source /questions/_shared/exam.sh
fresh_ns j-prism
fresh_dir /course/sim-j/3
kubectl -n j-prism run unit-31 --image=nginx:1.27-alpine --labels=tier=edge
kubectl -n j-prism run unit-32 --image=nginx:1.27-alpine --labels=tier=core
kubectl -n j-prism run unit-33 --image=nginx:1.27-alpine --labels=tier=edge
kubectl -n j-prism wait --for=condition=Ready pod --all --timeout=180s
