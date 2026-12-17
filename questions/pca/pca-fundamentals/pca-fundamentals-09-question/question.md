Which component is the right fit for a batch job that finishes before it could ever be scraped?

- [ ] Federation
- [x] Pushgateway
- [ ] Alertmanager
- [ ] Blackbox exporter

---

The job pushes its result to the Pushgateway, and Prometheus scrapes the Pushgateway.
