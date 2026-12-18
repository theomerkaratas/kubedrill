Which command signs a package?

- [ ] `helm sign --key 'name' --keyring ~/.gnupg/secring.gpg ./chart`
- [ ] `helm package --gpg --key 'name' --keyring ~/.gnupg/secring.gpg ./chart`
- [ ] `helm repo sign --key 'name' --keyring ~/.gnupg/secring.gpg ./chart`
- [x] `helm package --sign --key 'name' --keyring ~/.gnupg/secring.gpg ./chart`

---

The signature is stored in a `.prov` file.
