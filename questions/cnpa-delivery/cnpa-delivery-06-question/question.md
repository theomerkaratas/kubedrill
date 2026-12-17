How is promotion from staging to production commonly modelled with GitOps?

- [ ] Rebuilding the image from source for production
- [ ] Changing the image tag to latest
- [x] A reviewed change to the production overlay or directory referencing the tested artifact
- [ ] Copying Pods between clusters

---

Promote the same immutable artifact and change only the configuration that selects it.
