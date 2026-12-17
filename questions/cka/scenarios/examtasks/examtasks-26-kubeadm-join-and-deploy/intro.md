Joining a worker is two steps: create a join command on the control plane, run it as root on the new machine. After that it is an ordinary node, and a `nodeSelector` can pin Pods to it.
