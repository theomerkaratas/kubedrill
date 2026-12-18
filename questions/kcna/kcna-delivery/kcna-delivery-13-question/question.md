Which command shows the events of an object, such as why a Pod could not be scheduled?

- [ ] kubectl top
- [ ] kubectl explain
- [ ] kubectl cluster-info
- [x] kubectl describe

---

`kubectl get events --sort-by=.lastTimestamp` lists events of a namespace.
