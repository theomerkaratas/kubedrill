source /questions/_shared/exam.sh
run "The value is correct" '[ "$(tr -d "[:space:]" < /course/admission-29/plugins)" = "$(grep -oP -- "--enable-admission-plugins=\K.*" /etc/kubernetes/manifests/kube-apiserver.yaml)" ]'
