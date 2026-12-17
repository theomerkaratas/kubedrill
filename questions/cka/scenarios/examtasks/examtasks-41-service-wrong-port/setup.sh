source /questions/_shared/exam.sh
fresh_ns examtasks-41
kubectl -n examtasks-41 create deployment web --image=nginx:1.27-alpine
kubectl -n examtasks-41 create service clusterip web --tcp=8080:8088
