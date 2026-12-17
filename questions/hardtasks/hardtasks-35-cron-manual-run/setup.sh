source /questions/_shared/exam.sh
fresh_ns hardtasks-35
fresh_dir /course/hardtasks/35
kubectl -n hardtasks-35 create cronjob report --image=busybox:1.36 --schedule='0 3 * * *' -- echo 'revenue ok: 4812'
