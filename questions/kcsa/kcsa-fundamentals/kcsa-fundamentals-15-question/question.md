Which command checks whether ServiceAccount `ci` in Namespace `dev` may create Deployments there?

- [ ] `kubectl describe can-i ci -n dev`, which shows the verbs of the account
- [x] `kubectl auth can-i create deployments -n dev --as=system:serviceaccount:dev:ci`
- [ ] `kubectl get rbac ci -n dev`, which lists the rules that apply to it
- [ ] `kubectl auth whoami ci -n dev`, which prints the permissions of the account

---

`--as` impersonates the ServiceAccount for the access review.
