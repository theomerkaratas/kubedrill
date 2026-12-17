source /questions/_shared/exam.sh
run "The value is right" '[ "$(xargs < /course/admission/38/plugins.txt)" = "$(grep -- --enable-admission-plugins /etc/kubernetes/manifests/kube-apiserver.yaml | cut -d= -f2)" ]'
