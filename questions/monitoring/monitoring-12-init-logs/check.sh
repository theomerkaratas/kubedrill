source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "migration 20931 applied" /course/mo12/init.txt'; }
check "init.txt has the migration id" t1
