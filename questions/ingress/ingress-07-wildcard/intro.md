A host may start with `*.`, which matches **exactly one** label:

```text
*.example.com   matches      a.example.com   b.example.com
                not          example.com     x.y.example.com
```
