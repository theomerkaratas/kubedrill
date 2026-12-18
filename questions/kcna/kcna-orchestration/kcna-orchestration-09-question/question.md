What is a headless Service (`clusterIP: None`)?

- [x] A Service without a virtual IP, where DNS returns the IPs of the individual Pods
- [ ] A Service that cannot be reached
- [ ] A Service that only works with Ingress
- [ ] A Service without a selector that is always empty

---

StatefulSets use headless Services to give each Pod a stable DNS name.
