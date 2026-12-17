source /questions/_shared/learn.sh
t1() { kubectl get namespace dradn14 --show-labels | grep -q "pod-security.kubernetes.io/enforce=restricted"; }
check "enforce is restricted" t1
