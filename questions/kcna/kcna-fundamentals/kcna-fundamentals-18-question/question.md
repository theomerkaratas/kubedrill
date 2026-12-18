What does it mean that Kubernetes is declarative?

- [ ] You must run all the commands of a change in a fixed order, one by one
- [ ] Every change is written as a script that is run exactly once by an operator
- [x] You describe the desired state, and controllers make the cluster match it
- [ ] Objects cannot be changed any more once they have been created in the cluster

---

This is the reconciliation loop: observe, compare with the spec, act, repeat.
