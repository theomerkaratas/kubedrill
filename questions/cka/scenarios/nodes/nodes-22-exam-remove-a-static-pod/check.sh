source /questions/_shared/exam.sh
run "The manifest is gone" '! grep -rq nx-ghost /etc/kubernetes/manifests'
soon "The Pod is gone" '! kubectl get pod nx-ghost-cka-control-plane'
