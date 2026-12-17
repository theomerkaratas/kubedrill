source /questions/_shared/exam.sh
fresh_ns ingress-43
kubectl -n ingress-43 create ingress docs --rule='/docs*=docs:80'
