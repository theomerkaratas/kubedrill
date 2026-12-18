source /questions/_shared/exam.sh
fresh_ns ckad-dns-lookup
fresh_dir /course/ckad/dns-lookup
kubectl -n ckad-dns-lookup create service clusterip store --tcp=80:80
