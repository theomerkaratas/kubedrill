source /questions/_shared/learn.sh
fresh_ns mo08
fresh_dir /course/mo08
for n in charlie alpha bravo; do
  kubectl -n mo08 create configmap $n
  sleep 2
done
