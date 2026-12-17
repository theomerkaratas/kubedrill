A Deployment has labels in **three** places, and they are not equal:

```text
kind: Deployment
metadata:
  labels:            ① on the Deployment     change any time
spec:
  selector:
    matchLabels:     ② how it finds its Pods  IMMUTABLE after creation
  template:
    metadata:
      labels:        ③ on the Pods           change any time
```

Kustomize's old `commonLabels` writes to all three. On an app that is already running, ② changes and the API server answers `field is immutable`. The newer `labels` field lets you choose:

```yaml
labels:
  - pairs: {team: blue}
    includeSelectors: false   # leave ② alone
    includeTemplates: true    # do write ③
```
