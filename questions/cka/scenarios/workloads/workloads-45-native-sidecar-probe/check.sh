source /questions/_shared/exam.sh
like "proxy is a native sidecar" workloads-45 job/export '{.spec.template.spec.initContainers[?(@.name=="proxy")].restartPolicy}' '^Always$'
soon "The Job completed" '[ "$(kubectl -n workloads-45 get job export -o jsonpath="{.status.succeeded}")" = 1 ]'
