Which series does Prometheus generate by itself for every scrape?

- [x] up and scrape_duration_seconds
- [ ] http_requests_total and process_cpu_seconds_total
- [ ] node_load1 and node_cpu_seconds_total
- [ ] alerts and rules

---

Also scrape_samples_scraped and scrape_series_added. They carry the job and instance labels of the target.
