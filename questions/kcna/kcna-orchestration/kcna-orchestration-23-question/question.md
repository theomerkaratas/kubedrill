What is the relationship between a PersistentVolume and a PersistentVolumeClaim?

- [ ] A volume requests storage from a claim
- [ ] They are two names for the same object
- [x] A claim is a request for storage that gets bound to a matching volume
- [ ] A claim is always created by the kubelet

---

A PV is the storage resource, a PVC is how a Pod's owner asks for it.
