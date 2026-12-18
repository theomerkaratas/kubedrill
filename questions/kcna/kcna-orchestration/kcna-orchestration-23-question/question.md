What is the relationship between a PersistentVolume and a PersistentVolumeClaim?

- [ ] A volume requests storage from a claim, and the claim provides it
- [ ] They are two different names for the same object in the API server
- [x] A claim is a request for storage that gets bound to a matching volume
- [ ] A claim is always created by the kubelet on the node when a Pod starts

---

A PV is the storage resource, a PVC is how a Pod's owner asks for it.
