has_chart() { helm list -n "$1" --filter "^$2\$" --deployed -o json | grep -q "\"chart\":\"$3\""; }
is_deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }
value_is() { [ "$(kubectl -n "$1" get deployment "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
uses_value() { helm get values "$2" -n "$1" -o json | grep -qF "$3"; }

check "crds.yaml contains the CRD of the chart" on "$CONTROLPLANE" "grep -q 'name: backupjobs.lab.example.com' /course/19/crds.yaml"
check "The CRD exists in the cluster" kubectl get crd backupjobs.lab.example.com
byhand() { kubectl get crd backupjobs.lab.example.com -o jsonpath='{.metadata.annotations}' | grep -q last-applied-configuration; }
check "The CRD was applied with kubectl" byhand
check "Release backup-operator is deployed in Namespace backup" has_chart backup backup-operator backup-operator-0.5.0
