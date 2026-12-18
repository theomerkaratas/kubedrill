What is Prometheus agent mode?

- [ ] A mode that runs Prometheus inside a Pod without a configuration file
- [ ] A mode in which Prometheus pulls from the Pushgateway only, and drops all other jobs
- [x] A mode in which Prometheus only scrapes and forwards samples with remote_write, with no local querying or alerting
- [ ] A mode that disables service discovery, so that only static targets can be scraped

---

It is meant for edge or per-cluster collectors that send data to a central system.
