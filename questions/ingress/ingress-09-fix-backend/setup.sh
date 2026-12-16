source /questions/_shared/learn.sh
fresh_ns ig09
fresh_dir /course/ig09
kubectl -n ig09 create service clusterip storefront --tcp=8080:80
kubectl -n ig09 create ingress store --rule='store.example.com/*=store-front:80'
