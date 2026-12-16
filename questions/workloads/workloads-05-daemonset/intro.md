A **DaemonSet** has no replica count. It runs one Pod **per node**: log collectors, monitoring agents, CNI plugins.

The control plane has a taint `node-role.kubernetes.io/control-plane:NoSchedule`, so a DaemonSet skips it unless its Pods **tolerate** that taint.
