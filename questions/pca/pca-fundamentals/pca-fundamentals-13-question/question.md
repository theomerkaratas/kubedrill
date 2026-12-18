What does `honor_labels: true` do in a scrape config?

- [ ] Encrypts the values of the labels, so that they can't be read from the API
- [ ] Sorts the labels alphabetically, so that the series have a stable identity
- [ ] Drops all labels of the target, and keeps only the name of the metric
- [x] Keeps labels from the scraped data when they conflict with server-side labels

---

It is typically used for the Pushgateway and for federation.
