What is label_replace used for?

- [ ] Deleting a time series
- [ ] Renaming a metric on disk
- [x] Creating or changing a label of every series from a regular expression applied to another label
- [ ] Changing the scrape interval of a target

---

It only changes the query result. Use relabeling in the scrape config to change stored series.
