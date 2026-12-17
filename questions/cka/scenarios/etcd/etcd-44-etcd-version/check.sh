source /questions/_shared/exam.sh
run "The image is right" '[ "$(xargs < /course/etcd/44/image.txt)" = "$(kubectl -n kube-system get pod -l component=etcd -o jsonpath="{.items[0].spec.containers[0].image}")" ]'
