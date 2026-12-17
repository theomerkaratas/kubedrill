source /questions/_shared/exam.sh
fresh_ns e-search
fresh_dir /course/sim-e/1
kubectl -n e-search create deployment search --image=nginx:1.27-alpine --replicas=2
kubectl -n e-search rollout status deployment search --timeout=180s
kubectl -n e-search set image deployment search nginx=nginx:1.27-alpine-hotfix9
