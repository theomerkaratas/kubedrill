How do you keep a failed hook Job for debugging, but remove a successful one?

- [x] `helm.sh/hook-delete-policy: hook-succeeded`
- [ ] `helm.sh/hook-delete-policy: hook-failed`
- [ ] `helm.sh/hook-delete-policy: before-hook-creation`
- [ ] No policy is needed, Helm does it

---

`hook-succeeded` deletes the resource only after it succeeded.
