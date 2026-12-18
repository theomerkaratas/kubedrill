How does a canary release work?

- [ ] All traffic is switched at once
- [ ] The new version is only tested in staging
- [ ] Only internal users can reach it forever
- [x] A small share of traffic goes to the new version first, then it is increased if all is well

---

Service meshes and ingress controllers can split traffic by weight.
