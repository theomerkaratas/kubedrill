# Which certificate is the impostor?

`/course/ct05` contains `a.crt`, `b.crt` and `c.crt`. Two are signed by the cluster CA (`/etc/kubernetes/pki/ca.crt`) and one is not. Write the **file name** of the one that is not into `/course/ct05/fake.txt`.

<details>
<summary>Hint 1</summary>

Run `openssl verify -CAfile` on each.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /course/ct05
for f in a b c; do openssl verify -CAfile /etc/kubernetes/pki/ca.crt $f.crt || true; done
echo b.crt > fake.txt
```

The subject can say anything. Only the signature proves who issued it.

</details>
