source /questions/_shared/exam.sh
fresh_ns troubleshoot-53
kubectl -n troubleshoot-53 create quota guard --hard=pods=0
kubectl -n troubleshoot-53 create deployment queue --image=nginx:1.27-alpine
