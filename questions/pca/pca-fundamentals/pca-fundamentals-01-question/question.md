Where does Prometheus store scraped samples by default?

- [ ] In Alertmanager
- [x] In a local time series database on disk
- [ ] In etcd
- [ ] In PostgreSQL

---

Prometheus has its own local TSDB. Long-term storage is added with remote write or projects such as Thanos.
