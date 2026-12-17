An attacker can change a MutatingWebhookConfiguration. Why is that severe?

- [x] They can alter objects on their way into the cluster, for example inject a container into every new Pod
- [ ] They can only rename Namespaces
- [ ] It only affects kubectl output
- [ ] Webhooks run only on deletes

---

Write access to admission configuration is close to cluster-admin.
