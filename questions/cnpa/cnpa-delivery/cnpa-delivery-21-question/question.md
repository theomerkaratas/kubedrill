What do sync waves do in Argo CD?

- [ ] Sync repositories in parallel, with each wave using its own set of workers
- [ ] Delete old resources first, and then create the new ones in the next wave
- [ ] Limit the sync to working hours, with one wave for each day of the week
- [x] Order the sync of resources, lower numbers first, using an annotation

---

The annotation is argocd.argoproj.io/sync-wave. It helps, for example, to create a Namespace or CRD before the resources that need it.
