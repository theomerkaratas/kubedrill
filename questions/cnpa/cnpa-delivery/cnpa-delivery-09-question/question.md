What should a responder usually do first in a production incident caused by a recent deploy?

- [x] Mitigate user impact, for example by rolling back
- [ ] Write the postmortem of the incident, while the details are still fresh
- [ ] Refactor the service that failed, so that the same bug can't come back
- [ ] Upgrade the cluster to the latest version, in case the cause lies there

---

Restore service first, then investigate the root cause.
