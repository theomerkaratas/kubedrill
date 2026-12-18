A target takes 15 seconds to answer and `scrape_timeout` is 10s. What happens?

- [ ] The last value is stored again, and the target stays up for the next scrape
- [ ] Prometheus waits until the target answers, and stores the sample then
- [x] The scrape fails and `up` is 0 for that target
- [ ] Prometheus restarts its scrape loop, and the targets are loaded from scratch

---

The timeout cannot be larger than the scrape interval.
