source /questions/_shared/etcd.sh
no_alarm() { out=$(lab alarm list) && ! grep -q NOSPACE <<<"$out"; }
writes() { lab put /app/.check ok; }
check "etcd-lab is running" running
check "No NOSPACE alarm is active" no_alarm
check "Writes are accepted again" writes
check "Key /app/owner is intact" key_is /app/owner platform-team
