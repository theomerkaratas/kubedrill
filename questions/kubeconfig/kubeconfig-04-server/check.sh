source /questions/_shared/learn.sh
t() { file_is /course/kc04/server.txt "$(on "$CONTROLPLANE" "awk '/server:/{print \$2; exit}' /etc/kubernetes/admin.conf")"; }
check "server.txt has the URL" t
