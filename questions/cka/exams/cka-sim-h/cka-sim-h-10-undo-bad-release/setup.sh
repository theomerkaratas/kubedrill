source /questions/_shared/exam.sh
fresh_ns h-invoice
fresh_dir /course/sim-h/10
kubectl -n h-invoice create deployment invoice-web --image=nginx:1.26-alpine --replicas=2
kubectl -n h-invoice rollout status deployment invoice-web --timeout=180s
kubectl -n h-invoice set image deployment invoice-web nginx=nginx:1.27-alpne
