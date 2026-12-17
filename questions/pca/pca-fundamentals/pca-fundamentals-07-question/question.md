How can a running Prometheus be told to reload its configuration?

- [x] Send it `SIGHUP`, or POST to `/-/reload` if the lifecycle API is enabled
- [ ] Call `/metrics` with a PUT request
- [ ] Delete its data directory
- [ ] It always requires a restart

---

`/-/reload` needs `--web.enable-lifecycle`.
