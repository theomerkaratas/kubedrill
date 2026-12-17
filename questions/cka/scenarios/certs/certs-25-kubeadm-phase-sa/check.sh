source /questions/_shared/learn.sh
t31() { on "$CONTROLPLANE" 'cd /course/ct25; test -s pki/sa.key && test -s pki/sa.pub && [ "$(openssl pkey -in pki/sa.key -pubout)" = "$(cat pki/sa.pub)" ]'; }
check "sa.pub is the public half of sa.key" t31
t32() { on "$CONTROLPLANE" 'cd /course/ct25; [ ! -e pki/ca.crt ]'; }
check "No certificates were generated" t32
