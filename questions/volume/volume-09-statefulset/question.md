# A disk for each replica

Create a StatefulSet named `queue` in Namespace `vol-queue`:

1. `2` replicas, image `busybox:1.36`, command `sleep 1d`, Pod label `app=queue`
2. Use the existing headless Service `queue` as its `serviceName`
3. **Each replica** must get its own `100Mi` `ReadWriteOnce` volume from the default StorageClass, using a claim template named `data`
4. Mount it at `/var/lib/queue`

<details>
<summary>Hint 1</summary>

A Deployment with one PVC would share that claim between all replicas. StatefulSets have `spec.volumeClaimTemplates` for this.

</details>

<details>
<summary>Hint 2</summary>

`volumeClaimTemplates` is on the same level as `template`. You do not add an entry under `volumes`, only a `volumeMounts` entry with the template's name.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: queue
  namespace: vol-queue
spec:
  serviceName: queue
  replicas: 2
  selector:
    matchLabels:
      app: queue
  template:
    metadata:
      labels:
        app: queue
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: queue
          image: busybox:1.36
          command: ["sleep", "1d"]
          volumeMounts:
            - name: data
              mountPath: /var/lib/queue
  volumeClaimTemplates:
    - metadata:
        name: data
      spec:
        accessModes: [ReadWriteOnce]
        resources:
          requests:
            storage: 100Mi
EOF
kubectl -n vol-queue rollout status statefulset/queue --timeout=120s
```

The claims are named `<template>-<statefulset>-<ordinal>`. They are not deleted when you scale down, so a replica gets its old data back.

</details>
