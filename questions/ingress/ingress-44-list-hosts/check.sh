source /questions/_shared/exam.sh
run "All three hosts" '[ "$(sort /course/ingress/44/hosts.txt | xargs)" = "a.kubedrill.local b.kubedrill.local c.kubedrill.local" ]'
