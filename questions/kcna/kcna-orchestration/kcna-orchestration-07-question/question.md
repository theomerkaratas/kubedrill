Which DNS name reaches the Service `db` in the namespace `data` from any namespace of a cluster using the default domain?

- [ ] data.db.svc.cluster.local
- [ ] db.svc.data.cluster.local
- [x] db.data.svc.cluster.local
- [ ] db.data.pod.cluster.local

---

The pattern is <service>.<namespace>.svc.<cluster-domain>. Inside the same namespace `db` is enough.
