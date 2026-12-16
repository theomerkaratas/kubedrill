is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment has the label" is k-ledger deployment/ledger '{.metadata.labels.cost-center}' cc-42
check "The Service has the label" is k-ledger service/ledger '{.metadata.labels.cost-center}' cc-42
check "The Pod template has the label" is k-ledger deployment/ledger '{.spec.template.metadata.labels.cost-center}' cc-42
safe() { is k-ledger deployment/ledger '{.metadata.labels.cost-center}' cc-42 && is k-ledger deployment/ledger '{.spec.selector.matchLabels}' '{"app":"ledger"}' && is k-ledger service/ledger '{.spec.selector}' '{"app":"ledger"}'; }
check "The selectors are unchanged" safe
