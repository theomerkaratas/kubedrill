A restore never writes into the running data directory. `etcdutl snapshot restore` builds a **new** directory, and then you tell etcd to start from it. On kubeadm that is the hostPath in the static Pod manifest; for an etcd run by systemd it is the unit file.

This lab uses a separate etcd, so you can break nothing.
