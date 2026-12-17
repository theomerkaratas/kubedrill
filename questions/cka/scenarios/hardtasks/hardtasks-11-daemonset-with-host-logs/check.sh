source /questions/_shared/constraint.sh
soon "It is ready on both nodes" '[ "$(kubectl -n hard-agents get ds log-agent -o jsonpath="{.status.numberReady}")" = 2 ]'
eq "/var/log comes from the host" hard-agents daemonset/log-agent '{.spec.template.spec.volumes[0].hostPath.path}' /var/log
eq "The mount is read-only" hard-agents daemonset/log-agent '{.spec.template.spec.containers[0].volumeMounts[0].readOnly}' true
eq "It is mounted at /host/log" hard-agents daemonset/log-agent '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /host/log
eq "CPU request 15m" hard-agents daemonset/log-agent '{.spec.template.spec.containers[0].resources.requests.cpu}' 15m
eq "Memory limit 24Mi" hard-agents daemonset/log-agent '{.spec.template.spec.containers[0].resources.limits.memory}' 24Mi
