What is the ALERTS series?

- [ ] A log of all the notifications that Alertmanager sent, with their receivers and status
- [x] A synthetic series Prometheus writes for pending and firing alerts, with an alertstate label
- [ ] A metric that is exported by Alertmanager about the alerts that it has received
- [ ] A list of the silences that are active, with the matchers and the end time of each

---

It lets you query or graph alerts, for example ALERTS{alertstate="firing"}.
