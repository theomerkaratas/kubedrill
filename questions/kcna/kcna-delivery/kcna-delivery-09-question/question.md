How does a canary release work?

- [ ] All traffic is switched at once, after the new version is tested
- [ ] The new version is only tested in staging, and never reaches users
- [ ] Only the internal users of the company can reach it, forever
- [x] A small share of traffic goes to the new version first, then grows

---

Service meshes and ingress controllers can split traffic by weight.
