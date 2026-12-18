What is $__rate_interval in Grafana used for?

- [x] A variable for the range of rate() queries that is based on the scrape interval and resolution of the panel
- [ ] The refresh time of the dashboard
- [ ] The retention of the data source
- [ ] The number of series in a panel

---

It makes sure the range holds enough samples, so graphs do not break when you zoom.
