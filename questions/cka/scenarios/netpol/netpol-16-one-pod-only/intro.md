A Pod is open until **some policy selects it**. From that moment only what a policy allows gets in. Pods that no policy selects stay open.

```text
podSelector: {}                    every Pod in the Namespace
podSelector: {matchLabels: {...}}  only these Pods
```
