How do init containers differ from regular containers in a Pod?

- [x] They run one after another to completion before the app containers start
- [ ] They run in parallel with the app containers for the whole life of the Pod
- [ ] They can only run as root
- [ ] They are restarted every minute

---

Init containers are used for setup such as waiting for a dependency or preparing files.
