What does a PodDisruptionBudget protect?

- [ ] Pods from being scheduled onto nodes that are marked as unschedulable
- [x] The availability of an application during voluntary disruptions such as node drains
- [ ] The cluster from API overload when many controllers update their objects
- [ ] Secrets from being read by Pods that do not have the right ServiceAccount

---

It limits how many Pods of a set may be unavailable at the same time during voluntary evictions.
