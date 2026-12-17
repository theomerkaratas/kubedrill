source /questions/_shared/exam.sh
fresh_ns k-relay
kubectl -n k-relay run relay-app --image=nginx:1.27-alpine --labels=app=relai
kubectl -n k-relay create service clusterip relay-svc --tcp=80:80
kubectl -n k-relay set selector service relay-svc app=relay
kubectl -n k-relay run relay-client --image=busybox:1.36 --command -- sleep infinity
