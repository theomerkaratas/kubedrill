source /questions/_shared/exam.sh
run "The mode is correct" 'm=$(kubectl -n kube-system get cm kube-proxy -o yaml | awk "/^ *mode:/{gsub(/\"/,\"\",\$2); print \$2; exit}"); [ "$(tr -d "[:space:]" < /course/nodenet-23/mode)" = "${m:-iptables}" ]'
