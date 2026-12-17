```text
helm upgrade app ./chart                  values from before are forgotten if you pass any new one
helm upgrade app ./chart --reuse-values   old values + what you pass now
```
