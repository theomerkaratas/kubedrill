source /questions/_shared/exam.sh
soon "MY_POD" 'kubectl -n ox-self exec whoami -- env | grep -qx MY_POD=whoami'
like "MY_NODE comes from the Downward API" ox-self pod/whoami '{.spec.containers[0].env[?(@.name=="MY_NODE")].valueFrom.fieldRef.fieldPath}' 'spec.nodeName'
