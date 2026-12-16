# Deploy the storefront

The developers handed you a values file for their application at `/course/6/values.yaml`.

1. Install chart `podinfo/podinfo` version `6.7.1` as Release `storefront` in Namespace `shop`. The Namespace does not exist yet
2. Use the values from `/course/6/values.yaml`
3. Because of an upcoming sale, it must run with `4` replicas instead of the number in the file
4. You are **not allowed to modify** the values file

<details>
<summary>Hint 1</summary>

You can pass a values file and override single keys in the same command. One of the two has higher precedence.

</details>

<details>
<summary>Hint 2</summary>

`-f <file>` for the file, `--set replicaCount=4` for the override, `--create-namespace` for the Namespace.

</details>

<details>
<summary>Show solution</summary>

```bash
cat /course/6/values.yaml

helm install storefront podinfo/podinfo --version 6.7.1 \
  -n shop --create-namespace \
  -f /course/6/values.yaml --set replicaCount=4

kubectl -n shop get deploy
```

`--set` has a higher precedence than `-f`.

</details>
