What does the kube-controller-manager do?

- [ ] Stores the state of the cluster in its own key-value database
- [ ] Starts the containers of the Pods that are assigned to a node
- [x] Runs controllers that move the actual state towards the desired state
- [ ] Authenticates users with client certificates only, and never with tokens

---

Node, Job, EndpointSlice and many more controllers run inside it, each in a loop: watch, compare, act.
