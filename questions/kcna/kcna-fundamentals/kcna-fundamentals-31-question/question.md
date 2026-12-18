Which tool and command take a backup of etcd?

- [ ] kubectl backup etcd
- [x] etcdctl snapshot save
- [ ] kubeadm etcd dump
- [ ] kubelet --backup

---

The snapshot can later be restored with etcdctl (or etcdutl) snapshot restore.
