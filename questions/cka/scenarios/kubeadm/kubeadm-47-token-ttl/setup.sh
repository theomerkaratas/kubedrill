source /questions/_shared/exam.sh
kubectl -n kube-system delete secret bootstrap-token-kd4711 --ignore-not-found
