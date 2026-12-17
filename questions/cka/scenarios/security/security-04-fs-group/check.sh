source /questions/_shared/learn.sh
g() { [ "$(kubectl -n se04 exec app -- stat -c %g /data)" = 3000 ]; }
check "/data belongs to group 3000" g
