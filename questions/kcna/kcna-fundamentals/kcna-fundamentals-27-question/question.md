Which command rolls a Deployment back to its previous revision?

- [ ] kubectl rollback deployment/web --previous
- [x] kubectl rollout undo deployment/web
- [ ] kubectl revert deployment/web --last
- [ ] kubectl delete rollout deployment/web

---

`kubectl rollout history` lists the revisions, and `--to-revision` goes back to a specific one.
