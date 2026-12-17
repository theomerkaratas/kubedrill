Two things turn a URL into an authorized request: a **token** in a header, and the right **path**.

```text
kubectl -n shop get pods
   ══
curl --cacert ca.crt -H "Authorization: Bearer $TOKEN" \
     https://127.0.0.1:6443/api/v1/namespaces/shop/pods
                            └─┬──┘ └──────┬──────┘ └┬─┘
                        core group    Namespace   resource
```
