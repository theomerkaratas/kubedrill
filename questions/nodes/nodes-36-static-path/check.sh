source /questions/_shared/exam.sh
run "It is right" '[ "$(xargs < /course/nodes/36/path.txt)" = "$(awk "/staticPodPath/{print \$2}" /var/lib/kubelet/config.yaml)" ]'
