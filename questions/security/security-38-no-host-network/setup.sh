source /questions/_shared/exam.sh
fresh_ns security-38
kubectl -n security-38 run exporter --image=busybox:1.36 --overrides='{"spec":{"hostNetwork":true,"terminationGracePeriodSeconds":1}}' --command -- sleep infinity
