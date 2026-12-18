A user wants to pass a multi-line certificate to a chart without pasting it into the shell. What is the best option?

- [ ] `--set tls.cert=cert.pem`
- [x] `--set-file tls.cert=cert.pem`
- [ ] `--set-string tls.cert=@cert.pem`
- [ ] `-f cert.pem`

---

`--set-file` reads the content of the file into the value.
