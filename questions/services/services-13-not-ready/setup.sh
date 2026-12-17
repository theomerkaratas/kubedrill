source /questions/_shared/learn.sh
fresh_ns sv13
fresh_dir /course/sv13
kubectl -n sv13 create service clusterip peers --clusterip=None --tcp=7000:7000
