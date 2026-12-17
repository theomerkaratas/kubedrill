# Containers in a Pod share the network

Pod `app` in Namespace `pd06` has containers `web` (nginx) and `probe` (busybox). From inside `probe`, fetch the page that `web` serves and save it to `/course/pd06/page.html` on the control plane.

<details>
<summary>Hint 1</summary>

`kubectl -n pd06 exec app -c probe -- wget -qO- localhost`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pd06 exec app -c probe -- wget -qO- localhost > /course/pd06/page.html
```

This is also why two containers in one Pod cannot both listen on port 80.

</details>
