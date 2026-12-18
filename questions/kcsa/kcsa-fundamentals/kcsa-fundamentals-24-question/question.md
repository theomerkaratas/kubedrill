What does hostNetwork: true in a Pod spec do, and why is it a risk?

- [x] The Pod uses the network namespace of the node, so it can see node traffic and bind node ports
- [ ] It gives the Pod a second network interface
- [ ] It encrypts the traffic of the Pod
- [ ] It limits the Pod to the Service network

---

Pod Security Standards forbid it in the Baseline and Restricted levels.
