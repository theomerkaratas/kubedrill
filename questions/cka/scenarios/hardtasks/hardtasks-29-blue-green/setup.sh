source /questions/_shared/exam.sh
fresh_ns hardtasks-29
kubectl -n hardtasks-29 create deployment site-blue --image=nginx:1.27-alpine
kubectl -n hardtasks-29 expose deployment site-blue --name=site --port=80
