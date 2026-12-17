The `images` field has a trap in its very first line:

```text
containers:                 images:
- name: web                   - name: nginx        ◀── matches the IMAGE name
  image: nginx:1.25-alpine      newTag: 1.27-alpine
         └───┘
```

`name` here is the part of `image:` before the `:`. It is **not** the name of the container.

If nothing matches, Kustomize doesn't warn you. It prints the YAML unchanged, `apply` says `unchanged`, and you wonder why production is still on the old version.
