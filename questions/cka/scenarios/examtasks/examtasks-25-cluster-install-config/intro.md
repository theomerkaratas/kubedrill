`kubeadm init` takes its settings from flags or from one file. `kubeadm config print init-defaults` gives you a starting file, `kubeadm config validate` tells you whether yours is right, and neither touches the running cluster.

Two kinds matter here: **InitConfiguration** (this node) and **ClusterConfiguration** (the whole cluster: version, subnets, endpoint).
