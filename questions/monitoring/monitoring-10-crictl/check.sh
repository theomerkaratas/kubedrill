source /questions/_shared/learn.sh
has() { on "$CONTROLPLANE" 'test -s /course/mo10/scheduler.log && grep -Eq "^[IWEF][0-9]{4}|schedul" /course/mo10/scheduler.log'; }
check "scheduler.log contains the scheduler's log" has
