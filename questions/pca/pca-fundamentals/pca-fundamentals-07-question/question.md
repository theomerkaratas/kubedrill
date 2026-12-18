How can a running Prometheus be told to reload its configuration?

- [x] Send it `SIGHUP`, or POST to `/-/reload` if the lifecycle API is enabled
- [ ] Call `/metrics` with a PUT request that has the new configuration in its body
- [ ] Delete its data directory, so that it reads the configuration again at its next start
- [ ] It always requires a restart, because the configuration is only read at startup

---

`/-/reload` needs `--web.enable-lifecycle`.
