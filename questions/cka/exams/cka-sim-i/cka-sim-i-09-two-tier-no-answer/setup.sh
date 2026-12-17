source /questions/_shared/exam.sh
fresh_ns i-echo
kubectl -n i-echo create deployment echo-web --image=nginx:1.27-alpine
kubectl -n i-echo create service clusterip echo-front --tcp=80:80
kubectl -n i-echo run echo-client --image=busybox:1.36 --command -- sleep infinity
