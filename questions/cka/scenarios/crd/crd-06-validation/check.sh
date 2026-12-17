source /questions/_shared/learn.sh
rejects() { local out; out=$(printf '%s\n' 'apiVersion: cr06.example.com/v1' 'kind: Backup' 'metadata: {name: probe, namespace: cr06}' 'spec: {retentionDays: 1}' | kubectl apply --dry-run=server -f - 2>&1) && return 1; echo "$out" | grep -q retentionDays; }
accepts() { printf '%s\n' 'apiVersion: cr06.example.com/v1' 'kind: Backup' 'metadata: {name: probe, namespace: cr06}' 'spec: {retentionDays: 30}' | kubectl apply --dry-run=server -f -; }
check "A Backup with retentionDays 1 is refused" rejects
check "A Backup with retentionDays 30 is accepted" accepts
