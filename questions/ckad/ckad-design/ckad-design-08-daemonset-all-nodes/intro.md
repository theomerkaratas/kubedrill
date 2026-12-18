A **DaemonSet** runs one Pod per node. The control plane node carries the taint `node-role.kubernetes.io/control-plane:NoSchedule`, so Pods stay away from it unless they tolerate it.
