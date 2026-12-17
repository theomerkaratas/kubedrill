source /questions/_shared/learn.sh
t() { kubectl -n pd07 exec app -- test -f /tmp/started; }
check "/tmp/started exists in the container" t
check "It was created by a postStart hook" is pd07 pod/app '{.spec.containers[0].lifecycle.postStart.exec.command[0]}' 'touch'
