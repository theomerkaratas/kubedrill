What does it mean that Kubernetes is declarative?

- [ ] You must run commands in a fixed order
- [ ] Every change is a script that runs once
- [x] You describe the desired state and controllers work to make the cluster match it
- [ ] Objects cannot be changed after they are created

---

This is the reconciliation loop: observe, compare with the spec, act, repeat.
