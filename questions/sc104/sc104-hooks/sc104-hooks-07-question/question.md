Which command runs the tests of an installed release and waits for them?

- [ ] `helm lint web`
- [ ] `helm install web --test`
- [x] `helm test web`
- [ ] `helm hook run web`

---

It starts every resource with `helm.sh/hook: test`.
