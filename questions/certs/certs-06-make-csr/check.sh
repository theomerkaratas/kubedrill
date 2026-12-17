source /questions/_shared/learn.sh
u() { on "$CONTROLPLANE" 'openssl req -in /course/ct06/nina.csr -noout -subject | grep -Eq "CN ?= ?nina"'; }
check "nina.csr is for user nina" u
g() { on "$CONTROLPLANE" 'openssl req -in /course/ct06/nina.csr -noout -subject | grep -Eq "O ?= ?developers"'; }
check "It is for group developers" g
k() { on "$CONTROLPLANE" 'grep -q "PRIVATE KEY" /course/ct06/nina.key'; }
check "nina.key is a private key" k
