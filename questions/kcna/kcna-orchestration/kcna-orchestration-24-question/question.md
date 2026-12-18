What does a StorageClass make possible?

- [ ] Encryption of all the Secrets that the cluster stores in etcd by default
- [x] Dynamic provisioning of PersistentVolumes when a claim is created
- [ ] Scheduling Pods to nodes that have fast disks and a lot of memory
- [ ] Backing up etcd on a schedule and storing the copies in a bucket

---

The provisioner behind the class creates the volume on demand.
