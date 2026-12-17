source /questions/_shared/learn.sh
t1() { kubectl get namespace dradn13 --show-labels | grep -q "pod-security.kubernetes.io/audit=baseline"; }
check "audit is baseline" t1
