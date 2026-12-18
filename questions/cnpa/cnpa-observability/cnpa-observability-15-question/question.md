What is the difference between Kyverno "Audit" and "Enforce" style policies?

- [ ] Enforce works only on Secrets, and Audit works on all the other kinds of objects
- [ ] They are identical, and only differ in the name of the field that sets the mode
- [ ] Audit deletes the resources that violate a rule, and Enforce ignores them
- [x] Audit reports violations and lets the request through; Enforce rejects it

---

Starting in audit mode shows the impact before anything is blocked.
