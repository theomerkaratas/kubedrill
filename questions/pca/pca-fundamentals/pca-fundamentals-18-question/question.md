A target takes 15 seconds to answer and `scrape_timeout` is 10s. What happens?

- [ ] The last value is stored again
- [ ] Prometheus waits until it answers
- [x] The scrape fails and `up` is 0 for that target
- [ ] Prometheus restarts

---

The timeout cannot be larger than the scrape interval.
