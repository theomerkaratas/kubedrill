source /questions/_shared/learn.sh
u() { [ "$(kubectl -n se03 exec app -- id -u)" = 1500 ]; }
g() { [ "$(kubectl -n se03 exec app -- id -g)" = 2500 ]; }
check "UID is 1500" u
check "GID is 2500" g
