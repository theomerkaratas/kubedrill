source /questions/_shared/exam.sh
on "$CONTROLPLANE" '[ ! -f /root/kube-scheduler.yaml.j12 ] || mv /root/kube-scheduler.yaml.j12 /etc/kubernetes/manifests/kube-scheduler.yaml'
fresh_ns j-manual
