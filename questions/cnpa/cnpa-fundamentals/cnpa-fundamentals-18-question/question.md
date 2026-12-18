How should secrets be handled in a declarative Git-based workflow?

- [ ] Put them in image labels, where the platform can read them at deploy time
- [x] Store only encrypted values or references to an external secret store
- [ ] Commit them in plain text to a private repository, with access for the team only
- [ ] Encode them in base64 and commit them, since that hides them from the reviewers

---

base64 is not encryption; tools such as External Secrets Operator or SOPS are common.
