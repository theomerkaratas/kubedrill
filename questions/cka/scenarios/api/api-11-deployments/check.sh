source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "DeploymentList" /course/api11/deployments.json'; }
check "deployments.json is the DeploymentList" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "billing" /course/api11/deployments.json'; }
check "It contains Deployment billing" t2
