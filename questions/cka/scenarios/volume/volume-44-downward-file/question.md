# Labels as a file

Create Pod `self` in `volume-44` with label `flavor=vanilla` (image `nginx:1.27-alpine`) which can read its own labels from `/etc/podinfo/labels`.

<details>
<summary>Hint</summary>

`volumes[].downwardAPI.items[].fieldRef.fieldPath: metadata.labels`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: self, namespace: volume-44, labels: {flavor: vanilla}}
spec:
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: info, mountPath: /etc/podinfo}]}]
  volumes:
    - name: info
      downwardAPI:
        items: [{path: labels, fieldRef: {fieldPath: metadata.labels}}]
YAML
kubectl -n volume-44 wait --for=condition=Ready pod/self --timeout=180s
```

</details>
