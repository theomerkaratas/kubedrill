What is a good way to monitor a batch job that runs once a night?

- [ ] Alert when the up series of the job is 1
- [ ] Scrape the job every second
- [x] Push or expose a gauge with the timestamp of the last success, and alert when it gets old
- [ ] Use a histogram of its CPU use

---

An expression such as time() - job_last_success_timestamp_seconds > 90000 is easy to alert on.
