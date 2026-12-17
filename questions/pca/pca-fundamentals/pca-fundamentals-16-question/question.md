What is the write-ahead log in Prometheus for?

- [x] Recovering recent samples after a crash or restart
- [ ] Sending alerts
- [ ] Rendering graphs
- [ ] Authenticating users

---

New samples are written to the WAL before they end up in a persisted block.
