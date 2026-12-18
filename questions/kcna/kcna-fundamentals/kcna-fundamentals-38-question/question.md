What does a higher PriorityClass allow a Pod to do when the cluster is full?

- [ ] Skip the scheduler
- [ ] Use more memory than its limit
- [x] Preempt (evict) lower-priority Pods to get scheduled
- [ ] Run on the control plane without a toleration

---

Preemption removes Pods of lower priority from a node so the pending one fits.
