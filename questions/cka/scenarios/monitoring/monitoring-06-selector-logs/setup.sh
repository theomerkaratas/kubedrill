source /questions/_shared/learn.sh
fresh_ns mo06
fresh_dir /course/mo06
for p in a b c; do
  msg="all good"; [ $p = b ] && msg="connection timeout"
  kubectl -n mo06 run api-$p --image=busybox:1.36 -l app=api -- sh -c "echo $msg; sleep 1d"
done
kubectl -n mo06 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
