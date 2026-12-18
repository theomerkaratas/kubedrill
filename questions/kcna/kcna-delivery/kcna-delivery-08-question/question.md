How does a blue/green deployment work?

- [x] A new version runs next to the old one, and traffic is switched over at once
- [ ] Pods are replaced one by one, and there is no second environment
- [ ] A small share of traffic goes to the new version first, step by step
- [ ] The old version is deleted before the new one starts, to save resources

---

Rollback is fast: switch the traffic back. The cost is running two full environments for a while.
