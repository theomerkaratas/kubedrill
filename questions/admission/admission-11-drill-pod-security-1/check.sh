source /questions/_shared/learn.sh
t1() { kubectl get namespace dradn11 --show-labels | grep -q "pod-security.kubernetes.io/enforce=baseline"; }
check "enforce is baseline" t1
