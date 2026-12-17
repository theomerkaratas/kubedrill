source /questions/_shared/exam.sh
run "The key is right" '[ "$(xargs < /course/etcd/39/key.txt)" = /registry/configmaps/etcd-39/needle ]'
