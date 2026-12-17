source /questions/_shared/constraint.sh
up "pricing is running" hard-qos deploy/pricing
soon "Its Pod is Guaranteed" 'kubectl -n hard-qos get pods -l app=pricing --field-selector=status.phase=Running -o jsonpath="{.items[*].status.qosClass}" | grep -qx Guaranteed'
eq "The CPU request of main is still 40m" hard-qos deploy/pricing '{.spec.template.spec.containers[?(@.name=="main")].resources.requests.cpu}' 40m
eq "The memory request of main is still 48Mi" hard-qos deploy/pricing '{.spec.template.spec.containers[?(@.name=="main")].resources.requests.memory}' 48Mi
eq "Both containers are still there" hard-qos deploy/pricing '{.spec.template.spec.containers[*].name}' "main metrics"
