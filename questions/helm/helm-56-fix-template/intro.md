When a chart fails, render it locally first. No cluster is involved and the error has a file and a line:

```text
helm template x ./chart
helm template x ./chart --debug   # also prints the broken output
```
