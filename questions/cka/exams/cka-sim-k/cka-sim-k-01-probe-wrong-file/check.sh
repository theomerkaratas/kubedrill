source /questions/_shared/exam.sh
eq "args are unchanged" k-probe pod/red-probe '{.spec.containers[0].args[0]}' 'touch /tmp/healthy; sleep infinity'
eq "The probe is still there, on the right file" k-probe pod/red-probe '{.spec.containers[0].livenessProbe.exec.command[1]}' /tmp/healthy
run "The Pod is stable" 'sleep 15; [ "$(kubectl -n k-probe get pod red-probe -o jsonpath="{.status.phase} {.status.containerStatuses[0].restartCount}")" = "Running 0" ]'
