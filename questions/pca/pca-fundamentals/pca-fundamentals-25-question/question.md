What does the flag --web.enable-lifecycle allow?

- [ ] Running Prometheus as a systemd service
- [ ] Starting more scrape threads
- [ ] Enabling the Pushgateway
- [x] Reloading the configuration and shutting down Prometheus through HTTP endpoints

---

With it, POST /-/reload and POST /-/quit work. Without it, send SIGHUP to reload.
