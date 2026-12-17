source /questions/_shared/exam.sh
fresh_ns pods-37
kubectl -n pods-37 run solo --image=nginx:1.25-alpine
kubectl -n pods-37 annotate pod solo kubedrill/original=yes
