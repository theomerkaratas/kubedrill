An attacker can change a MutatingWebhookConfiguration. Why is that severe?

- [x] They can alter objects on their way into the cluster, such as injecting a container into Pods
- [ ] They can only rename Namespaces, which has no effect on the workloads in them
- [ ] It only affects the output of kubectl, which changes how objects are printed
- [ ] Webhooks run only on deletes, and so they can only block the removal of objects

---

Write access to admission configuration is close to cluster-admin.
