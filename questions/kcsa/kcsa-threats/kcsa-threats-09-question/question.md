A user may create Pods in a Namespace but may not read Secrets. Why is that still a risk?

- [ ] Secrets are public by default
- [x] They can create a Pod that mounts a Secret and prints it
- [ ] The scheduler reveals Secrets in Events
- [ ] Creating Pods grants cluster-admin

---

Permission to create workloads implies indirect access to what those workloads can use.
