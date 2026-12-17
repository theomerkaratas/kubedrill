source /questions/_shared/exam.sh
soon "An agent runs on cka-worker" 'kubectl -n troubleshoot-55 get pods --field-selector=spec.nodeName=cka-worker,status.phase=Running -o name | grep -q agent'
