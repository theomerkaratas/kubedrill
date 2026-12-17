# Logs from a Pod with two containers

Pod `shop` in Namespace `mo03` has two containers. One of them printed a license key at startup.

Find it and write **only the key** into `/course/mo03/key.txt`.

<details>
<summary>Hint 1</summary>

The container names: `kubectl -n mo03 get pod shop -o jsonpath='{.spec.containers[*].name}'`

</details>

<details>
<summary>Hint 2</summary>

`kubectl -n mo03 logs shop --all-containers --prefix`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n mo03 logs shop --all-containers --prefix
echo KD-7741-XZ > /course/mo03/key.txt
```

`--prefix` puts the container name in front of every line, so you can see who said what.

</details>
