source /questions/_shared/learn.sh
t1() { kubectl get namespace dradn12 --show-labels | grep -q "pod-security.kubernetes.io/warn=restricted"; }
check "warn is restricted" t1
