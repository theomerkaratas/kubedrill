The `issuer` line is only text. Two different CAs can have the **same name**. The proof is the signature:

```text
openssl verify -CAfile candidate.crt leaf.crt
leaf.crt: OK            this CA signed it
error ... failed        it did not
```
