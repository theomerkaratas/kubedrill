Which command checks whether ServiceAccount `ci` in Namespace `dev` may create Deployments there?

- [ ] `kubectl describe can-i ci`
- [x] `kubectl auth can-i create deployments -n dev --as=system:serviceaccount:dev:ci`
- [ ] `kubectl get rbac ci`
- [ ] `kubectl auth whoami ci`

---

`--as` impersonates the ServiceAccount for the access review.
