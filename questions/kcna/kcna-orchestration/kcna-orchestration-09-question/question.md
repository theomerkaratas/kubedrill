What is a headless Service (`clusterIP: None`)?

- [x] A Service without a virtual IP, where DNS returns the Pod IPs
- [ ] A Service that cannot be reached from any other Pod in the cluster
- [ ] A Service that only works when it is used together with an Ingress
- [ ] A Service without a selector, which always has zero endpoints

---

StatefulSets use headless Services to give each Pod a stable DNS name.
