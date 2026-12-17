source /questions/_shared/learn.sh
bad() { local out; out=$(printf '%s\n' 'apiVersion: cr12.example.com/v1' 'kind: Report' 'metadata: {name: probe, namespace: cr12}' 'spec: {}' | kubectl apply --dry-run=server -f - 2>&1) && return 1; echo "$out" | grep -q format; }
check "A Report without format is refused" bad
good() { printf '%s\n' 'apiVersion: cr12.example.com/v1' 'kind: Report' 'metadata: {name: probe, namespace: cr12}' 'spec: {format: csv}' | kubectl apply --dry-run=server -f -; }
check "A Report with format is accepted" good
