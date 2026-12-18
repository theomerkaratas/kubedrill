# Pull from a private registry

The team's images live in the private registry `registry.kubedrill.test`, user `ci-bot`, password `s3cret-pass`.

In Namespace `extra-reg`, create a `docker-registry` Secret `regcred` with these credentials. Make every Pod that runs as ServiceAccount `builder` use it automatically.

Then create Deployment `builder-app` (1 replica, image `registry.kubedrill.test/team/app:1.0`) which runs as `builder`. The image cannot be pulled in this lab, which is fine.

**Constraints**
- The Secret must reach the Pods through the ServiceAccount, not through the Deployment

<details>
<summary>Hint</summary>

Put the Secret on the ServiceAccount (`imagePullSecrets`), not on the Deployment: Pods get it from their ServiceAccount when they are created.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n extra-reg create secret docker-registry regcred --docker-server=registry.kubedrill.test --docker-username=ci-bot --docker-password=s3cret-pass
kubectl -n extra-reg patch serviceaccount builder -p '{"imagePullSecrets":[{"name":"regcred"}]}'
kubectl -n extra-reg create deployment builder-app --image=registry.kubedrill.test/team/app:1.0 --replicas=1
kubectl -n extra-reg set serviceaccount deployment builder-app builder
```

</details>
