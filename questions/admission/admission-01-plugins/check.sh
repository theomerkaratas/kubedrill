source /questions/_shared/learn.sh
p() { file_is /course/ad01/plugins.txt "$(on "$CONTROLPLANE" "grep -- '--enable-admission-plugins=' /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2")"; }
check "plugins.txt has the flag value" p
