# What belongs to this app?

Namespace `k-inspect` contains many objects. Some of them were created from `/course/k39`.

1. Using `kubectl` and the kustomization, write the objects which belong to it to `/course/k39/objects.txt`, in the format `kind/name`
2. One of them is a ConfigMap with a generated name. Write only that **full name**, including the suffix, to `/course/k39/configmap.txt`

<details>
<summary>Hint 1</summary>

`-k` is not only for `kubectl apply`.

</details>

<details>
<summary>Hint 2</summary>

`kubectl get -k <dir> -o name`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/k39
kubectl get -k . -o name > objects.txt
cat objects.txt

grep '^configmap/' objects.txt | cut -d/ -f2 > configmap.txt
cat configmap.txt
```

`-k` works with `apply`, `get`, `describe`, `diff` and `delete`.

</details>
