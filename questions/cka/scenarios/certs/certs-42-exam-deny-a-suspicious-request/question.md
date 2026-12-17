# Deny a suspicious request

Two signing requests are waiting: `cx-emre` and `cx-root`. One of them asks for a certificate in the group `system:masters`. **Deny that one and approve the other.**

<details>
<summary>Hint</summary>

Decode `.spec.request` and read its subject with `openssl req -noout -subject`.

</details>

<details>
<summary>Show solution</summary>

```bash
for c in cx-emre cx-root; do if kubectl get csr $c -o jsonpath='{.spec.request}' | base64 -d | openssl req -noout -subject | grep -q masters; then kubectl certificate deny $c; else kubectl certificate approve $c; fi; done
```

</details>
