source /questions/_shared/learn.sh
h() { kubectl -n sv15 exec app -- cat /etc/hosts | grep -Eq '^10\.20\.30\.40[[:space:]]+old-erp'; }
check "old-erp resolves to 10.20.30.40 inside the Pod" h
