What does a PodDisruptionBudget limit?

- [x] How many Pods of an application may be down during voluntary disruptions
- [ ] How much CPU and memory the Pods of an application may use in total
- [ ] Which nodes the Pods of an application may run on, depending on their labels
- [ ] How long the Pods of an application may live before they are replaced

---

Draining a node respects PodDisruptionBudgets. Crashes and node failures are involuntary and not covered.
