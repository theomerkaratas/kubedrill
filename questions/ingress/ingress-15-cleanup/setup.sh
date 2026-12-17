source /questions/_shared/learn.sh
fresh_ns ig15
fresh_dir /course/ig15
kubectl -n ig15 create ingress help --rule='docs.example.com/*=docs-v1:80'
kubectl -n ig15 create ingress portal --rule='docs.example.com/*=docs-v2:80'
