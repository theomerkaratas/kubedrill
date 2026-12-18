# Mi, Gi and m: the units

In Namespace `units`, create a Pod `cache` with image `nginx:1.27-alpine` and one container which:

1. requests a **quarter of a core** and **128 mebibytes** of memory
2. is limited to **half a core** and **256 mebibytes** of memory

Then write how many **bytes** the memory request is, as a plain number, into `/course/resources/1/bytes`.

<details>
<summary>Hint</summary>

Generate the YAML with `kubectl run cache --image=nginx:1.27-alpine -n units --dry-run=client -o yaml` and add `resources`. 1Mi is 1024 × 1024 bytes.

---

A container can state two numbers for CPU and for memory:

- **request**: what it is guaranteed. The scheduler only places the Pod on a node that still has this much free.
- **limit**: the most it may use. Above the CPU limit it is **slowed down**. Above the memory limit it is **killed** (`OOMKilled`).

**CPU**

CPU is counted in cores. `m` means *millicore*, a thousandth of a core.

```
1      = 1000m   one core
500m   = 0.5     half a core
250m   = 0.25    a quarter of a core
100m   = 0.1     a tenth of a core
```

**Memory**

Memory is counted in bytes, and there are **two families** of units.

```
binary (with an i), steps of 1024        decimal (no i), steps of 1000

1Ki  kibibyte = 1,024 bytes              1k  kilobyte = 1,000 bytes
1Mi  mebibyte = 1,048,576 bytes          1M  megabyte = 1,000,000 bytes
1Gi  gibibyte = 1,073,741,824 bytes      1G  gigabyte = 1,000,000,000 bytes
```

A trick to remember it: the **i** is for b**i**nary. `Mi` is "**me**ga b**i**nary" = **mebi**.

In the exam you will almost always type `Mi` and `Gi`.

**In YAML**

```
resources:
  requests:
    cpu: 250m
    memory: 128Mi
  limits:
    cpu: 500m
    memory: 256Mi
```

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: cache
  namespace: units
spec:
  containers:
    - name: cache
      image: nginx:1.27-alpine
      resources:
        requests:
          cpu: 250m
          memory: 128Mi
        limits:
          cpu: 500m
          memory: 256Mi
EOF
echo $((128 * 1024 * 1024)) > /course/resources/1/bytes
```

</details>
