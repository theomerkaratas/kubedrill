How should secrets be handled in a declarative Git-based workflow?

- [ ] Put them in image labels
- [x] Store only encrypted values or references to an external secret store
- [ ] Commit them in plain text to a private repository
- [ ] Encode them in base64 and commit them

---

base64 is not encryption; tools such as External Secrets Operator or SOPS are common.
