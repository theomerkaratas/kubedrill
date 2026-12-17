source /questions/_shared/exam.sh
fresh_ns workloads-43
kubectl -n workloads-43 create deployment edge --image=nginx:1.25-alpine
kubectl -n workloads-43 rollout status deploy edge --timeout=180s
kubectl -n workloads-43 set image deploy edge nginx=nginx:1.26-alpine
kubectl -n workloads-43 rollout status deploy edge --timeout=180s
kubectl -n workloads-43 set image deploy edge nginx=nginx:1.27-alpine
kubectl -n workloads-43 rollout status deploy edge --timeout=180s
