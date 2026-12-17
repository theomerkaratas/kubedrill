source /questions/_shared/learn.sh
fresh_ns project-dns-b
fresh_dir /course/sim-b/16
# Start from the stock zone list, also if another exam has changed it
kubectl -n kube-system get configmap coredns -o yaml |
  sed -E '/resourceVersion:/d; s/kubernetes .*cluster\.local in-addr/kubernetes cluster.local in-addr/' | kubectl apply -f -
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=180s
kubectl -n project-dns-b run dns-check --image=busybox:1.36 --command -- sleep 1d
kubectl -n project-dns-b wait --for=condition=Ready pod/dns-check --timeout=180s
