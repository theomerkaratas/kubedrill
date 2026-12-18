What is federation in Prometheus?

- [ ] Merging two alert rules into one, which then fires for the groups of both
- [ ] Running Grafana in two regions, with the same data source in each of them
- [x] One Prometheus scraping selected series from another through `/federate`
- [ ] Sharing one TSDB directory between two servers, which both write blocks into it

---

It is usually used to pull aggregated series upward.
