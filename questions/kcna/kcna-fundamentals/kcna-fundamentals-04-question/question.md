Which component runs on every node and makes sure the containers of the Pods assigned to it are running?

- [x] kubelet
- [ ] kube-scheduler
- [ ] etcd
- [ ] CoreDNS

---

The kubelet gets PodSpecs from the API server, talks to the container runtime, and reports the status back.
