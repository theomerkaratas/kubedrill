Two Prometheus servers in a pair send the same alert to Alertmanager. What happens?

- [ ] Two notifications are sent
- [ ] The alert is silenced
- [ ] Alertmanager rejects the second one with an error
- [x] Alertmanager deduplicates them and sends one notification

---

Run both Prometheus servers with the same rules and send to all Alertmanager instances, instead of load balancing.
