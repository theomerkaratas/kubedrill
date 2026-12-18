What are status conditions of a custom resource good for?

- [x] Telling users and other controllers in a standard form whether the resource is ready and why not
- [ ] Setting the desired state of the resource, which the controller then applies
- [ ] Storing credentials that the controller needs to reach the external system
- [ ] Defining the schema of the resource, which the API server validates against

---

Typical conditions are Ready, Synced and Progressing, each with a status, reason and message.
