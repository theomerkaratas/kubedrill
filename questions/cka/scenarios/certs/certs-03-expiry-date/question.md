# When does this one expire?

Save the output of openssl showing the **end date** of `/etc/kubernetes/pki/apiserver.crt` into `/course/ct03/end.txt` (one line, starting with `notAfter=`).

<details>
<summary>Hint 1</summary>

`-noout -enddate`

</details>

<details>
<summary>Show solution</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate > /course/ct03/end.txt
```

openssl works on any certificate, including ones kubeadm knows nothing about.

</details>
