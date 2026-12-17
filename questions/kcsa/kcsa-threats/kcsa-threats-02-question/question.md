An attacker with node access wants a Pod that survives deletion through the API. What might they use?

- [ ] An EndpointSlice
- [x] A static Pod manifest in the kubelet's manifest directory
- [ ] A PodDisruptionBudget
- [ ] A ResourceQuota

---

The kubelet recreates static Pods from the file, independently of the API object.
