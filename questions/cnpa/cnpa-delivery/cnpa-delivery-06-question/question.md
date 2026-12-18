How is promotion from staging to production commonly modelled with GitOps?

- [ ] Rebuilding the image from source for production, with the same tag as in staging
- [ ] Changing the image tag to latest in the production overlay of the repository
- [x] A reviewed change to the production overlay or directory referencing the tested artifact
- [ ] Copying the Pods from the staging cluster to the production cluster directly

---

Promote the same immutable artifact and change only the configuration that selects it.
