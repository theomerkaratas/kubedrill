# Which replica is unhappy?

There are three Pods with label `app=api` in Namespace `mo06`. Exactly one of them logs `connection timeout`.

Write the **name of that Pod** into `/course/mo06/pod.txt`.

<details>
<summary>Hint 1</summary>

`kubectl -n mo06 logs -l app=api --prefix`

</details>

<details>
<summary>Hint 2</summary>

Add `| grep timeout`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo06 logs -l app=api --prefix | grep timeout
echo api-b > /course/mo06/pod.txt
```

One command instead of three, and it works the same with thirty Pods.

</details>
