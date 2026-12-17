You want to drop targets **before** they are scraped, based on a discovered label. What do you use?

- [ ] `metric_relabel_configs`
- [ ] A recording rule
- [ ] `write_relabel_configs`
- [x] `relabel_configs`

---

`relabel_configs` runs on targets before the scrape. `metric_relabel_configs` runs on the samples after it.
