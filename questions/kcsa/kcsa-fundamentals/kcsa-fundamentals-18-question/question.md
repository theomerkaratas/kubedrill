What changes by default in a bound ServiceAccount token compared with the old Secret-based token?

- [x] It expires and is tied to the Pod it was issued for
- [ ] It never expires
- [ ] It is stored in kube-public
- [ ] It is shared by all Pods in the cluster

---

Projected tokens are time-limited, audience-bound and invalid once the Pod is gone.
