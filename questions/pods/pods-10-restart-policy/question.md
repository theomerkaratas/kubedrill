# Fail once and stay failed

Create a Pod `app` in Namespace `pd10` with image `busybox:1.36` running `false` (which exits with an error at once). It must **not** be restarted, and end up in phase `Failed`.

<details>
<summary>Hint 1</summary>

`kubectl run --help`, look for `--restart`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n pd10 run app --image=busybox:1.36 --restart=Never --command -- false
kubectl -n pd10 wait --for=jsonpath='{.status.phase}'=Failed pod/app --timeout=180s
```

With the default policy you would have got CrashLoopBackOff.

</details>
