source /questions/_shared/exam.sh
fresh_ns vx-archive
fresh_dir /course/volume-26
kubectl delete namespace vx-archive --ignore-not-found --timeout=180s
kubectl create namespace vx-archive
kubectl delete pv vx-archive-pv --ignore-not-found --timeout=60s
