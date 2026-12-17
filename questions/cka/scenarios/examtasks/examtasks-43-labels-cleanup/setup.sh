source /questions/_shared/exam.sh
fresh_ns examtasks-43
for p in one:test:alex two:test:sam three:prod:alex four:test:alex five:prod:sam; do IFS=: read n e o <<<"$p"; kubectl -n examtasks-43 run $n --image=nginx:1.27-alpine --labels=env=$e,owner=$o; done
