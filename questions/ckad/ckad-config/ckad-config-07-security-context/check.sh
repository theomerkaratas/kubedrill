source /questions/_shared/exam.sh
soon "The Pod is running" '[ "$(kubectl -n ckad-security-context get pod hardened -o jsonpath="{.status.phase}")" = Running ]'
run "Runs as UID and GID 10001" '[ "$(kubectl -n ckad-security-context exec hardened -- id -u):$(kubectl -n ckad-security-context exec hardened -- id -g)" = 10001:10001 ]'
run "runAsNonRoot is set" '[ "$(kubectl -n ckad-security-context get pod hardened -o jsonpath="{.spec.securityContext.runAsNonRoot}{.spec.containers[0].securityContext.runAsNonRoot}")" != "" ]'
eq "Root file system is read-only" ckad-security-context pod/hardened '{.spec.containers[0].securityContext.readOnlyRootFilesystem}' true
eq "Privilege escalation is not allowed" ckad-security-context pod/hardened '{.spec.containers[0].securityContext.allowPrivilegeEscalation}' false
eq "All capabilities are dropped" ckad-security-context pod/hardened '{.spec.containers[0].securityContext.capabilities.drop[0]}' ALL
run "Seccomp profile is RuntimeDefault" '[ "$(kubectl -n ckad-security-context get pod hardened -o jsonpath="{.spec.securityContext.seccompProfile.type}{.spec.containers[0].securityContext.seccompProfile.type}")" = RuntimeDefault ]'
run "Writing to the root file system fails" '! kubectl -n ckad-security-context exec hardened -- touch /test'
