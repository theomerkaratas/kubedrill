A taint keeps Pods off a node unless they tolerate it. A toleration only *allows* scheduling there. If the Pod must land on that node, combine it with a selector or affinity.
