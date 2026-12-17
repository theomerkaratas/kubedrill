source /questions/_shared/learn.sh
fresh_ns ig11
fresh_dir /course/ig11
kubectl -n ig11 create ingress shop --rule='shop.example.com/*=web:80'
