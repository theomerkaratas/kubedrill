source /questions/_shared/exam.sh
fresh_ns hardtasks-28
fresh_dir /course/hardtasks/28
kubectl delete csr hardtasks-28 --ignore-not-found
node_sh <<'SH'
openssl req -new -newkey rsa:2048 -nodes -keyout /course/hardtasks/28/mira.key -out /course/hardtasks/28/mira.csr -subj /CN=mira 2>/dev/null
SH
