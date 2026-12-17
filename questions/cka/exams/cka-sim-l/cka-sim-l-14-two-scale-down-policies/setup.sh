source /questions/_shared/exam.sh
fresh_ns l-quote
kubectl -n l-quote create deployment quote-api --image=nginx:1.27-alpine --replicas=3
kubectl -n l-quote set resources deployment quote-api --requests=cpu=20m
