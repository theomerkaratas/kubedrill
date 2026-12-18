Two Prometheus servers in a pair send the same alert to Alertmanager. What happens?

- [ ] Two notifications are sent, one for each of the Prometheus servers of the pair
- [ ] The alert is silenced automatically, until one of the two servers stops sending it
- [ ] Alertmanager rejects the second one with an error, and logs a conflict for it
- [x] Alertmanager deduplicates them and sends one notification

---

Run both Prometheus servers with the same rules and send to all Alertmanager instances, instead of load balancing.
