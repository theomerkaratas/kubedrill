source /questions/_shared/exam.sh
eq "Init container fetch exists" ckad-init-container pod/site '{.spec.initContainers[0].name}' fetch
eq "Container web exists" ckad-init-container pod/site '{.spec.containers[0].name}' web
soon "The Pod is running" '[ "$(kubectl -n ckad-init-container get pod site -o jsonpath="{.status.phase}")" = Running ]'
soon "web serves the page written by the init container" 'kubectl -n ckad-init-container exec site -c web -- wget -qO- localhost | grep -q "<h1>ready</h1>"'
