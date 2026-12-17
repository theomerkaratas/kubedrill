source /questions/_shared/learn.sh
u() { [ "$(kubectl -n se01 exec app -- id -u)" = 1000 ]; }
check "The process runs as UID 1000" u
