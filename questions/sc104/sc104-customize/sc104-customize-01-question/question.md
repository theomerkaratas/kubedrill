A chart has `replicas: 2` in `values.yaml`. You run `helm install web ./chart -f prod.yaml --set replicas=5`, and `prod.yaml` sets `replicas: 3`. How many replicas does the release get?

- [x] 5, because `--set` overrides values files
- [ ] 3, because the last file wins over the flag
- [ ] 2, because defaults can't be overridden
- [ ] 8, because the values are added

---

Order of priority: chart defaults, parent values, `-f` files in order, then `--set`.
