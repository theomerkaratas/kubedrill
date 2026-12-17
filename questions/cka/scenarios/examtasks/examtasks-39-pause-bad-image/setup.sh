source /questions/_shared/exam.sh
fresh_ns examtasks-39
kubectl -n examtasks-39 create deployment shop --image=nginx:1.27-alpine
kubectl -n examtasks-39 rollout status deployment shop --timeout=120s
kubectl -n examtasks-39 set image deployment shop nginx=nginx:1.27-alpnie
