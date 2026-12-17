Helm keeps the values of every revision, not only the current one:

```text
helm get values app --revision 2
```
