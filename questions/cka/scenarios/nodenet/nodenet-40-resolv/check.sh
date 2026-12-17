source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodenet/40/ns.txt)" = "$(awk "/^nameserver/{print \$2; exit}" /etc/resolv.conf)" ]'
