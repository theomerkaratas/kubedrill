How does a blue/green deployment work?

- [x] A new version runs next to the old one, and traffic is switched over at once
- [ ] Pods are replaced one by one
- [ ] A small share of traffic goes to the new version
- [ ] The old version is deleted before the new one starts

---

Rollback is fast: switch the traffic back. The cost is running two full environments for a while.
