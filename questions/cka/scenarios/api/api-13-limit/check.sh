source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "continue" /course/api13/page.json'; }
check "page.json has a continue token" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "ConfigMapList" /course/api13/page.json'; }
check "It is a ConfigMapList" t2
