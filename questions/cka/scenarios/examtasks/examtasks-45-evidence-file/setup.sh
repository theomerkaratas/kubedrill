source /questions/_shared/exam.sh
fresh_ns examtasks-45
fresh_dir /course/examtasks/45
kubectl -n examtasks-45 run importer --image=busybox:1.36 --restart=Never --command -- sh -c 'echo "row 5531: unexpected delimiter"; exit 3'
