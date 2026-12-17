source /questions/_shared/learn.sh
fresh_ns rb08
fresh_dir /course/rb08
kubectl -n rb08 create serviceaccount bot
kubectl -n rb08 create deployment web --image=nginx:1.27-alpine
kubectl -n rb08 rollout status deploy/web --timeout=180s
