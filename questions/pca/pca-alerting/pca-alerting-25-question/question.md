What do time_intervals (mute_time_intervals) in Alertmanager do?

- [ ] Delete the alerts that are older than the interval, before they are sent anywhere
- [ ] Set the evaluation interval of the rules that the routes of Alertmanager refer to
- [ ] Define the times at which Prometheus scrapes the targets that the routes cover
- [x] Stop notifications of the routes that reference them during the given times

---

Useful for maintenance windows that repeat, such as nights or weekends.
