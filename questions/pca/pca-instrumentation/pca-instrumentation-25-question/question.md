What is a good way to monitor a batch job that runs once a night?

- [ ] Alert when the up series of the job is 1, as that means it has finished
- [ ] Scrape the job every second, so that no run of it is missed by the server
- [x] Push or expose a gauge with the timestamp of the last success, and alert when it is old
- [ ] Use a histogram of its CPU use, and alert when the buckets stop growing at night

---

An expression such as time() - job_last_success_timestamp_seconds > 90000 is easy to alert on.
