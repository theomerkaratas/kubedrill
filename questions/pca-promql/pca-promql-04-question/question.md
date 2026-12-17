How do you select series where `code` starts with 5?

- [ ] `{code!="5"}`
- [x] `{code=~"5.."}`
- [ ] `{code like "5%"}`
- [ ] `{code="5*"}`

---

`=~` matches a fully anchored regular expression.
