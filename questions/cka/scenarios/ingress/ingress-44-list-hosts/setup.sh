source /questions/_shared/exam.sh
fresh_ns ingress-44
fresh_dir /course/ingress/44
kubectl -n ingress-44 create ingress one --rule='a.kubedrill.local/*=a:80' --rule='b.kubedrill.local/*=b:80'
kubectl -n ingress-44 create ingress two --rule='c.kubedrill.local/*=c:80'
