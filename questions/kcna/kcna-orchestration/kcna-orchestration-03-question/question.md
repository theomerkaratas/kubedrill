What does a Service of type LoadBalancer do on a cloud provider?

- [ ] Balances the load between the API servers of the control plane nodes
- [ ] Load-tests the application before the first release goes to production
- [x] Asks the provider for an external load balancer in front of the Service
- [ ] Creates a new node pool with more machines for the Service Pods

---

It builds on NodePort and ClusterIP, which are created automatically.
