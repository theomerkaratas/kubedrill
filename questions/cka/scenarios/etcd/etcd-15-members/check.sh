source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "started.*cka-control-plane" /course/et15/members.txt'; }
check "members.txt lists the member" t1
