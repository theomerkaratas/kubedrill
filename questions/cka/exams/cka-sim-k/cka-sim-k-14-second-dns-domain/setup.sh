source /questions/_shared/exam.sh
fresh_ns k-dns
node_sh <<'SH'
if kubectl -n kube-system get configmap coredns -o yaml | grep -q drill.internal; then
  kubectl -n kube-system get configmap coredns -o yaml | sed 's/ drill.internal//g' | kubectl apply -f -
  kubectl -n kube-system rollout restart deployment coredns
  kubectl -n kube-system rollout status deployment coredns --timeout=180s
fi
SH
kubectl -n k-dns run dns-probe --image=busybox:1.28 --command -- sleep infinity
kubectl -n k-dns wait --for=condition=Ready pod/dns-probe --timeout=180s
