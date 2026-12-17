source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "apiserver" /course/ax22/certs.txt'; }
check "certs.txt has the apiserver certificate" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "RESIDUAL" /course/ax22/certs.txt'; }
check "certs.txt has the residual time column" t2
