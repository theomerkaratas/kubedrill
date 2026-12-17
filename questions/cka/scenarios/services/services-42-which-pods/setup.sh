source /questions/_shared/exam.sh
fresh_ns services-42
fresh_dir /course/services/42
kubectl -n services-42 run ash --image=nginx:1.27-alpine --labels=in-pool=yes
kubectl -n services-42 run birch --image=nginx:1.27-alpine --labels=in-pool=no
kubectl -n services-42 run cedar --image=nginx:1.27-alpine --labels=in-pool=yes
kubectl -n services-42 create service clusterip pool --tcp=80:80
kubectl -n services-42 set selector service pool in-pool=yes
