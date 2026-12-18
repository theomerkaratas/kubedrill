What does STRICT mTLS in a service mesh such as Istio enforce?

- [ ] Images must be signed by a trusted key before the proxy lets them be started
- [x] Workloads accept only mutually authenticated TLS traffic
- [ ] Only one replica may exist for each workload, so that the identity is unique
- [ ] Pods must run as root, so that the proxy can set up the rules for the traffic

---

Plaintext connections to the workload are refused.
