source /questions/_shared/learn.sh
fresh_ns h49
fresh_dir /course/h49
learn_chart /course/h49/chart

helm install api /course/h49/chart -n h49
kubectl -n h49 set image deployment/api-hello web=nginx:1.25-alpine
