What does the cloud-controller-manager do?

- [ ] Builds the container images of the cluster in the cloud, then pushes them
- [ ] Replaces etcd in managed clusters, and stores the cluster state in the cloud
- [ ] Provisions the control plane nodes by itself when the cluster is created
- [x] Runs controllers that talk to the cloud provider's API, such as for load balancers

---

It separates cloud-specific logic from the core of Kubernetes.
