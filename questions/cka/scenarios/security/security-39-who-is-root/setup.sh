source /questions/_shared/exam.sh
fresh_ns security-39
fresh_dir /course/security/39
for p in oak:false elm:true fir:false; do kubectl -n security-39 run ${p%%:*} --image=busybox:1.36 --overrides='{"spec":{"containers":[{"name":"c","image":"busybox:1.36","command":["sleep","infinity"],"securityContext":{"privileged":'${p##*:}'}}]}}'; done
