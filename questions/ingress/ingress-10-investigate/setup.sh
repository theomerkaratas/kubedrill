source /questions/_shared/learn.sh
fresh_ns ig10
fresh_dir /course/ig10
kubectl -n ig10 create ingress payments --rule='payroll.example.com/*=hr:80'
kubectl -n ig10 create ingress misc --rule='pay.example.com/*=checkout-v2:80'
kubectl -n ig10 create ingress web --rule='www.example.com/*=web:80'
