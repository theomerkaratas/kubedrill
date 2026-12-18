What is the difference between `relabel_configs` and `metric_relabel_configs`?

- [ ] The first is for alerts and the second is for the panels of dashboards
- [ ] The second runs only at startup, and the first runs after every scrape
- [x] The first acts on targets before the scrape, the second on samples after it
- [ ] There is none, as the two names are used for the same configuration key

---

To drop an expensive metric, use metric_relabel_configs.
