A release shows the status `failed` after an install. What do you do before you try the install again?

- [ ] Install under the same name again, without changing the chart or the values
- [x] Find the cause, then uninstall the release or use `helm upgrade --install`
- [ ] Delete `Chart.lock` and run the same install again
- [ ] Change the `appVersion` of the chart and install again

---

A failed first install still reserves the release name.
