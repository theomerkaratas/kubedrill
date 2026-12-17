source /questions/_shared/learn.sh
bad() { local out; out=$(printf '%s\n' 'apiVersion: cr11.example.com/v1' 'kind: Report' 'metadata: {name: probe, namespace: cr11}' 'spec: {format: docx}' | kubectl apply --dry-run=server -f - 2>&1) && return 1; echo "$out" | grep -q format; }
check "format docx is refused" bad
good() { printf '%s\n' 'apiVersion: cr11.example.com/v1' 'kind: Report' 'metadata: {name: probe, namespace: cr11}' 'spec: {format: csv}' | kubectl apply --dry-run=server -f -; }
check "format csv is accepted" good
