source /questions/_shared/exam.sh
fresh_ns ckad-jsonpath-report
fresh_dir /course/ckad/jsonpath-report
for spec in fe-1:frontend:nginx:1.27-alpine fe-2:frontend:nginx:1.27-alpine fe-3:frontend:nginx:1.26-alpine be-1:backend:busybox:1.36 be-2:backend:nginx:1.27-alpine; do
  name=${spec%%:*}; rest=${spec#*:}; tier=${rest%%:*}; image=${rest#*:}
  kubectl -n ckad-jsonpath-report run $name --image=$image --labels=tier=$tier --command -- sleep 3600
done
