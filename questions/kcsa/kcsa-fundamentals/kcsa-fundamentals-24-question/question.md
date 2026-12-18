What does hostNetwork: true in a Pod spec do, and why is it a risk?

- [x] The Pod uses the network namespace of the node, so it can see node traffic and bind ports
- [ ] It gives the Pod a second network interface, which has direct access to the node network
- [ ] It encrypts the traffic of the Pod, which then can't be inspected by the node itself
- [ ] It limits the Pod to the Service network, so that it can't reach the Pods of others

---

Pod Security Standards forbid it in the Baseline and Restricted levels.
