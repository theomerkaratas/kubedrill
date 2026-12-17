Making something configurable is always the same two steps:

```text
1. put a hole in the template     owner: {{ .Values.owner }}
2. someone fills it               --set owner=alice
```

What if nobody fills it? Give it a fallback with `default`, and wrap strings in `quote`:

```text
owner: {{ .Values.owner | default "nobody" | quote }}
         └── take this      └── or this      └── in "quotes"
```

The `|` works like a pipe in the shell: the value flows from left to right through each function.
