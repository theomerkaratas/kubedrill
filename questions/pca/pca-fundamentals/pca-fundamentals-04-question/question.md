Which flag controls how long Prometheus keeps data based on time?

- [ ] `--web.max-age`, which limits the age of the samples that the API returns
- [ ] `--scrape.keep`, which sets how long the scraped samples are kept in memory
- [x] `--storage.tsdb.retention.time`
- [ ] `--query.lookback-delta`, which limits how far back a query looks for samples

---

The default is 15 days.
