What do sync waves do in Argo CD?

- [ ] Sync repositories in parallel
- [ ] Delete old resources first
- [ ] Limit the sync to working hours
- [x] Order the sync of resources, lower numbers first, using an annotation

---

The annotation is argocd.argoproj.io/sync-wave. It helps, for example, to create a Namespace or CRD before the resources that need it.
