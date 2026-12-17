source /questions/_shared/exam.sh
fresh_ns netpol-57
kubectl -n netpol-57 run suspect --image=nginx:1.27-alpine
