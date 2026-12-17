source /questions/_shared/exam.sh
fresh_ns troubleshoot-46
kubectl -n troubleshoot-46 create deployment pinger --image=busybox:1.36 -- /usr/bin/slepp infinity
