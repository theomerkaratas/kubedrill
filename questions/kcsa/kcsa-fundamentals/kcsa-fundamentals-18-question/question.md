What changes by default in a bound ServiceAccount token compared with the old Secret-based token?

- [x] It expires and is tied to the Pod it was issued for
- [ ] It never expires, so that long-running Pods don't have to ask for a new one
- [ ] It is stored in kube-public, where all of the Pods can read it from the API
- [ ] It is shared by all Pods in the cluster, which makes it easier to rotate

---

Projected tokens are time-limited, audience-bound and invalid once the Pod is gone.
