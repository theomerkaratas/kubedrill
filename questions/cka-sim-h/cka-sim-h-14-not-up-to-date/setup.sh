source /questions/_shared/exam.sh
fresh_ns h-slate
kubectl -n h-slate create deployment slate-api --image=nginx:1.26-alpine
kubectl -n h-slate rollout status deployment slate-api --timeout=180s
kubectl -n h-slate rollout pause deployment slate-api
kubectl -n h-slate set image deployment slate-api nginx=nginx:1.27-alpine
