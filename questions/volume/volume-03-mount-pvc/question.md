# Make the content persistent

Deployment `blog` in Namespace `vol-blog` loses all its content whenever its Pod is replaced. A PersistentVolumeClaim `blog-content` has already been created for it.

1. Mount the claim `blog-content` into the `nginx` container at `/usr/share/nginx/html`
2. Make sure the Deployment is running again

The claim is `Pending` right now. Find out whether that is a problem.

<details>
<summary>Hint 1</summary>

Look at the `VOLUMEBINDINGMODE` of the default StorageClass: `kubectl get storageclass`

</details>

<details>
<summary>Hint 2</summary>

With `WaitForFirstConsumer` a claim stays Pending until a Pod uses it. Add `volumes` with `persistentVolumeClaim.claimName` and a matching `volumeMounts` entry.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n vol-blog patch deployment blog -p '
spec:
  template:
    spec:
      volumes:
        - name: content
          persistentVolumeClaim:
            claimName: blog-content
      containers:
        - name: nginx
          volumeMounts:
            - name: content
              mountPath: /usr/share/nginx/html
'
kubectl -n vol-blog rollout status deployment/blog --timeout=120s
```

`kubectl edit deployment` works just as well. The claim binds as soon as the new Pod is scheduled.

</details>
