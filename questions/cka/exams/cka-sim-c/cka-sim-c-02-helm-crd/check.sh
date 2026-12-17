source /questions/_shared/learn.sh
check "Release probe-operator is deployed in probe-system" deployed probe-system probe-operator
check "The CRD is installed" kubectl get crd uptimechecks.lab.kubedrill.io
value() { [ "$(kubectl get uptimechecks.lab.kubedrill.io homepage -o jsonpath='{.spec.intervalSeconds}')" = '45' ]; }
check "UptimeCheck homepage exists with intervalSeconds: 45" value
