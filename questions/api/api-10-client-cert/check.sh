source /questions/_shared/learn.sh
check "code.txt has the status for the token" file_is /course/api10/code.txt 403
ok() { on "$CONTROLPLANE" 'grep -Eq "NodeList" /course/api10/nodes.json' && on "$CONTROLPLANE" 'grep -Eq "cka-worker" /course/api10/nodes.json'; }
check "nodes.json is the NodeList, fetched as admin" ok
