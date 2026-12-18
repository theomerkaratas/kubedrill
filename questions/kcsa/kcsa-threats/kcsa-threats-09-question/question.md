A user may create Pods in a Namespace but may not read Secrets. Why is that still a risk?

- [ ] Secrets are public by default, and only hidden from users who lack a Role
- [x] They can create a Pod that mounts a Secret and prints it
- [ ] The scheduler reveals the Secrets of a Pod in the Events that it writes
- [ ] Creating Pods grants cluster-admin to the user for the rest of the Namespace

---

Permission to create workloads implies indirect access to what those workloads can use.
