What is label_replace used for?

- [ ] Deleting a time series from the TSDB when its label matches a regular expression
- [ ] Renaming a metric on disk, for all of the blocks that contain the series of it
- [x] Creating or changing a label of every series from a regular expression on another label
- [ ] Changing the scrape interval of a target, depending on one of the labels that it has

---

It only changes the query result. Use relabeling in the scrape config to change stored series.
