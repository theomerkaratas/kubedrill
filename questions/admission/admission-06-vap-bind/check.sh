source /questions/_shared/learn.sh
no() { local out; out=$(kubectl -n ad06 create configmap probe --dry-run=server 2>&1) && return 1; echo "$out" | grep -q "team label"; }
check "A ConfigMap without a team label is refused" no
other() { kubectl -n default create configmap probe --dry-run=server; }
check "Other Namespaces are unaffected" other
