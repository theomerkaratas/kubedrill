# openssl: PEM and DER

A vendor sent you `/course/ct19/vendor.der`. Convert it to PEM and save it as `/course/ct19/vendor.crt`.

<details>
<summary>Hint 1</summary>

`-inform der`

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct19
openssl x509 -inform der -in vendor.der -out vendor.crt
head -1 vendor.crt
```

The extension means nothing. `.crt` files can be either format, so look at the first line.

</details>
