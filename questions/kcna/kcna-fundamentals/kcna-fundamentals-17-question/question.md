What does the cloud-controller-manager do?

- [ ] Builds container images in the cloud
- [ ] Replaces etcd in managed clusters
- [ ] Provisions the control plane nodes by itself
- [x] Runs controllers that talk to the cloud provider's API, for example for load balancers and node lifecycle

---

It separates cloud-specific logic from the core of Kubernetes.
