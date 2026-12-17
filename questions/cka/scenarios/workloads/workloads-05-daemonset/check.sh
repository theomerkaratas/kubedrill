source /questions/_shared/learn.sh
check "DaemonSet agent has a ready Pod on both nodes" is wl05 daemonset/agent '{.status.numberReady}' 2
