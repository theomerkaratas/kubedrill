source /questions/_shared/learn.sh
m() { [ "$(kubectl -n se02 exec app -c main -- id -u)" = 1000 ]; }
h() { [ "$(kubectl -n se02 exec app -c helper -- id -u)" = 2000 ]; }
check "main runs as 1000" m
check "helper runs as 2000" h
