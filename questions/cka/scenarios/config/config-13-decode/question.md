# Read a Secret

Secret `vault` in Namespace `cf13` has a key `pin`. Write the decoded value into `/course/cf13/pin.txt`.

<details>
<summary>Hint 1</summary>

jsonpath, then `base64 -d`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n cf13 get secret vault -o jsonpath='{.data.pin}' | base64 -d > /course/cf13/pin.txt
```

That was the whole protection. This is why RBAC on Secrets matters.

</details>
