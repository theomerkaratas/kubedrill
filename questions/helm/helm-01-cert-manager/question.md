# Install cert-manager and create a ClusterIssuer

The platform team wants to manage TLS certificates with cert-manager. The Helm repository `jetstack` is already configured.

1. Create Namespace `cert-manager`
2. Install Helm chart `jetstack/cert-manager` version `v1.16.2` (with `crds.enabled=true`) into the new Namespace. The Helm Release should be called `cert-manager`
3. Update the `ClusterIssuer` resource in `/course/1/cluster-issuer.yaml` to include `crlDistributionPoints: ["http://example.com/crl"]` under `spec.selfSigned`
4. Create the `ClusterIssuer` resource from `/course/1/cluster-issuer.yaml`

> It is not required for cert-manager to issue real certificates. Installing the chart and the ClusterIssuer as requested is enough.

<details>
<summary>Hint 1</summary>

The ClusterIssuer is validated by a webhook which cert-manager itself runs. Think about what has to be ready before you apply it.

</details>

<details>
<summary>Hint 2</summary>

`helm install <release> <chart> -n <ns> --version <v> --set crds.enabled=true --wait`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl create namespace cert-manager

helm install cert-manager jetstack/cert-manager -n cert-manager \
  --version v1.16.2 --set crds.enabled=true --wait
```

Edit the file with `vim`, so that it contains:

```yaml
spec:
  selfSigned:
    crlDistributionPoints: ["http://example.com/crl"]
```

or do the same with `sed`, then create it:

```bash
sed -i 's|selfSigned: {}|selfSigned:\n    crlDistributionPoints: ["http://example.com/crl"]|' /course/1/cluster-issuer.yaml
kubectl apply -f /course/1/cluster-issuer.yaml
kubectl get clusterissuer
```

`--wait` matters: the ClusterIssuer is validated by the cert-manager webhook, so creating it before the webhook is running fails.

</details>
