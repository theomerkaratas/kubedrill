What is the write-ahead log in Prometheus for?

- [x] Recovering the recent samples after a crash or a restart
- [ ] Sending alerts to Alertmanager when the server is under heavy load
- [ ] Rendering graphs in the web UI from the newest samples of the head
- [ ] Authenticating users that call the HTTP API of the Prometheus server

---

New samples are written to the WAL before they end up in a persisted block.
