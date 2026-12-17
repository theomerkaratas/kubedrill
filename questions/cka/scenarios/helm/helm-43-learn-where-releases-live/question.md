# Where does Helm keep its memory?

Release `ledger` in Namespace `h43` was installed and then upgraded a few times. Don't change it, investigate it.

1. Look at its history with Helm
2. Now find the same information **with kubectl only**: list the Secrets in the Namespace
3. Write the number of revisions into `/course/h43/count.txt`
4. Write the full name of the Secret that holds the **current** revision into `/course/h43/current.txt`

<details>
<summary>Hint 1</summary>

`helm history ledger -n h43` and `kubectl -n h43 get secrets`

</details>

<details>
<summary>Hint 2</summary>

Helm labels its Secrets: `kubectl -n h43 get secrets -l owner=helm --show-labels`

</details>

<details>
<summary>Show solution</summary>

```bash
helm history ledger -n h43
kubectl -n h43 get secrets -l owner=helm --show-labels

echo 4 > /course/h43/count.txt
echo sh.helm.release.v1.ledger.v4 > /course/h43/current.txt
```

One install and three upgrades make four revisions, so there are four Secrets, and `v4` is the current one. Its label says `status=deployed`, the older ones say `status=superseded`.

</details>
