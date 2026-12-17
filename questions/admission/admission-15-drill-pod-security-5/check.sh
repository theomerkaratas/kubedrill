source /questions/_shared/learn.sh
t1() { kubectl get namespace dradn15 --show-labels | grep -q "pod-security.kubernetes.io/warn=baseline"; }
check "warn is baseline" t1
