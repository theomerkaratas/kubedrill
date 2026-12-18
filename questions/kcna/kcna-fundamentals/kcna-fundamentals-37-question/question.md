Which QoS class does a Pod get when all its containers set requests equal to limits for CPU and memory?

- [ ] Burstable
- [ ] BestEffort
- [ ] Critical
- [x] Guaranteed

---

BestEffort Pods have no requests or limits and are evicted first under node pressure.
