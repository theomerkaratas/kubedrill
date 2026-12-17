source /questions/_shared/learn.sh
fresh_ns sv04
fresh_dir /course/sv04
kubectl -n sv04 run client --image=busybox:1.36 -- sleep 1d
kubectl -n sv04 wait --for=condition=Ready pod/client --timeout=180s
