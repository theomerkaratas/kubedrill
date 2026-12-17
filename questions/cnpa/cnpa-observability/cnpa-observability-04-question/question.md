How is service-to-service traffic commonly authenticated and encrypted without changing application code?

- [ ] A shared password in a ConfigMap
- [x] mTLS provided by a service mesh
- [ ] Readiness probes
- [ ] NodePort Services

---

Meshes such as Istio or Linkerd issue workload certificates and terminate mTLS.
