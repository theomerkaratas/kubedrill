source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "beta-cfg" /course/api12/beta.json'; }
check "beta.json contains beta-cfg" t1
n() { on "$CONTROLPLANE" '! grep -q alpha-cfg /course/api12/beta.json'; }
check "beta.json does not contain alpha-cfg" n
