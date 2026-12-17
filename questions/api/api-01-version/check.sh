source /questions/_shared/learn.sh
ok() { on "$CONTROLPLANE" 'grep -Eq "gitVersion.*v1" /course/api01/version.json'; }
check "version.json contains the server's gitVersion" ok
