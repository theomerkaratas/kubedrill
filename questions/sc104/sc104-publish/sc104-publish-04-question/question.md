Which command signs a package?

- [ ] `helm sign ./chart`
- [ ] `helm package --gpg ./chart`
- [ ] `helm repo sign ./chart`
- [x] `helm package --sign --key 'name' --keyring ~/.gnupg/secring.gpg ./chart`

---

The signature is stored in a `.prov` file.
