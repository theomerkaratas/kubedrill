An upgrade changes a Deployment, but the new Pods crash. Which flag makes Helm go back to the old revision on its own?

- [ ] `--force`
- [ ] `--dry-run`
- [ ] `--no-hooks`
- [x] `--atomic`

---

`--atomic` rolls back when the upgrade fails, and also waits for readiness.
