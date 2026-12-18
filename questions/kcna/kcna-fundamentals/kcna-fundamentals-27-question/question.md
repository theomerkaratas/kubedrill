Which command rolls a Deployment back to its previous revision?

- [ ] kubectl rollback deployment/web
- [x] kubectl rollout undo deployment/web
- [ ] kubectl revert deployment/web
- [ ] kubectl delete rollout web

---

`kubectl rollout history` lists the revisions, and `--to-revision` goes back to a specific one.
