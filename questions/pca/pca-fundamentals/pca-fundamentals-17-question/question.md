What does `remote_write` do?

- [ ] Writes alerts to Slack, using the webhook that is set in the configuration
- [ ] Lets users edit the configuration over HTTP, and reloads it when it is valid
- [ ] Copies logs to disk, so that they can be read by the exporters of the node
- [x] Sends ingested samples to another system, for example long-term storage

---

Mimir, Thanos Receive and similar systems accept it.
