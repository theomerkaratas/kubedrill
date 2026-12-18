An attacker with node access wants a Pod that survives deletion through the API. What might they use?

- [ ] An EndpointSlice that points to the address of a Pod on the node of the attacker
- [x] A static Pod manifest in the kubelet's manifest directory
- [ ] A PodDisruptionBudget that keeps the Pod from being evicted by the controllers
- [ ] A ResourceQuota that stops the controllers from deleting more than a set number

---

The kubelet recreates static Pods from the file, independently of the API object.
