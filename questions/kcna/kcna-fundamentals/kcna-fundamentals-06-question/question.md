What does the kube-controller-manager do?

- [ ] Stores the cluster state
- [ ] Starts containers on a node
- [x] Runs controllers that move the actual state of the cluster towards the desired state
- [ ] Authenticates users with certificates only

---

Node, Job, EndpointSlice and many more controllers run inside it, each in a loop: watch, compare, act.
