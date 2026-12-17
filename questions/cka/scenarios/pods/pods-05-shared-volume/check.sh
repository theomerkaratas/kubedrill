source /questions/_shared/learn.sh
r() { [ "$(kubectl -n pd05 exec app -c reader -- cat /data/msg)" = hello ]; }
check "reader sees what writer wrote" r
