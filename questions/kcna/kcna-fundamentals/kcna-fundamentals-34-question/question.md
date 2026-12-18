What does a toleration on a Pod do?

- [ ] Forces the Pod onto a tainted node
- [ ] Makes the Pod ignore its resource limits
- [x] Allows the Pod to be scheduled on nodes with a matching taint
- [ ] Lets the Pod restart more often

---

A toleration only permits. To force a Pod onto a node, add a nodeSelector or node affinity too.
