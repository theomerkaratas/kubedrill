# Certificate maintenance

The security team wants the serving certificate of the API server replaced today, before it gets anywhere near its expiry date.

On the control plane:

1. Save the expiration dates of all certificates which kubeadm manages to `/course/kubeadm-09/expiration.txt`
2. Renew **only** the `apiserver` certificate
3. Make sure the running kube-apiserver actually serves the new certificate

<details>
<summary>Hint 1</summary>

`kubeadm certs` does the first two. For the third, ask yourself when a running process reads its certificate, and how you restart a static Pod.

</details>

<details>
<summary>Hint 2</summary>

`kubeadm certs check-expiration`, `kubeadm certs renew apiserver`, then move `/etc/kubernetes/manifests/kube-apiserver.yaml` away for a moment and back.

</details>

<details>
<summary>Show solution</summary>

```bash
kubeadm certs check-expiration | tee /course/kubeadm-09/expiration.txt

kubeadm certs renew apiserver
```

The certificate on disk is new now, but kube-apiserver is a static Pod. Restart it by moving its manifest out of the manifests directory, waiting until the container is gone, and moving it back:

```bash
mv /etc/kubernetes/manifests/kube-apiserver.yaml /tmp/
for i in $(seq 60); do [ -z "$(crictl ps -q --name kube-apiserver 2>/dev/null)" ] && break; sleep 2; done

mv /tmp/kube-apiserver.yaml /etc/kubernetes/manifests/
for i in $(seq 60); do kubectl get --raw=/readyz >/dev/null 2>&1 && break; sleep 2; done
```

Compare the certificate on disk with the one that is being served:

```bash
openssl x509 -noout -serial -in /etc/kubernetes/pki/apiserver.crt
echo | openssl s_client -connect 127.0.0.1:6443 2>/dev/null | openssl x509 -noout -serial
```

In the exam you don't need the loops: move the file out, wait about 20 seconds while watching `crictl ps`, and move it back. `kubectl` will not answer while the API server is down.

</details>
