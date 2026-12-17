source /questions/_shared/constraint.sh
fresh_dir /course/hard/8
fresh_ns hard-dns
on "$CONTROLPLANE" "export KUBECONFIG=/etc/kubernetes/admin.conf; kubectl -n kube-system get configmap coredns -o yaml | sed -E '/resourceVersion:/d; /^ *hosts \{/,/^ *\}/d' | kubectl apply -f -"
kubectl -n kube-system rollout restart deploy coredns
kubectl -n kube-system rollout status deploy coredns --timeout=180s
kubectl -n hard-dns run resolver --image=busybox:1.36 --command -- sleep 1d
kubectl -n hard-dns wait --for=condition=Ready pod/resolver --timeout=180s
