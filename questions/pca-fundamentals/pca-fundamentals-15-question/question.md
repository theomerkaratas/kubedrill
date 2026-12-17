What is the difference between `relabel_configs` and `metric_relabel_configs`?

- [ ] The first is for alerts, the second for dashboards
- [ ] The second runs only at startup
- [x] The first acts on targets before the scrape, the second on samples after it
- [ ] There is none

---

To drop an expensive metric, use metric_relabel_configs.
