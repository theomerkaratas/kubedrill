What does the flag --web.enable-lifecycle allow?

- [ ] Running Prometheus as a systemd service, with a unit file that it writes itself
- [ ] Starting more scrape threads, so that more targets can be scraped in parallel
- [ ] Enabling the Pushgateway, so that batch jobs can send their metrics to the server
- [x] Reloading the configuration and shutting down Prometheus through HTTP endpoints

---

With it, POST /-/reload and POST /-/quit work. Without it, send SIGHUP to reload.
