source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "listening on queue invoices" /course/mo14/worker.txt'; }
check "worker.txt has the queue name" t1
