Where does Prometheus store scraped samples by default?

- [ ] In Alertmanager, which keeps them until the alerts that use them are resolved
- [x] In a local time series database on disk
- [ ] In etcd, next to the objects of the cluster in which it runs
- [ ] In PostgreSQL, through the storage adapter that comes with the server

---

Prometheus has its own local TSDB. Long-term storage is added with remote write or projects such as Thanos.
