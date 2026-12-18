What does kube-proxy do?

- [ ] Authenticates users to the API server, by checking their certificates on each node
- [ ] Pulls container images from the registry for the Pods that are scheduled on its node
- [x] Programs node networking rules so Service addresses reach backend Pods
- [ ] Encrypts Secrets on the node, before the kubelet mounts them into a Pod

---

It should run with protected credentials, since it shapes traffic on every node.
