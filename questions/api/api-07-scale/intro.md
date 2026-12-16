Pods live in the core group under `/api/v1`. **Every other group** lives under `/apis/<group>/<version>`:

```text
/api/v1/namespaces/NS/pods
/apis/apps/v1/namespaces/NS/deployments/web
/apis/apps/v1/namespaces/NS/deployments/web/scale    ◀── subresource
```
