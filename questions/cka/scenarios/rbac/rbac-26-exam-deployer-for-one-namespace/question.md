# Deployer for one Namespace

Create ServiceAccount `pipeline` in Namespace `rx-ci`. It must be able to `get`, `list`, `create` and `update` Deployments in that Namespace, and nothing on Secrets. Use a Role `deployer` and a RoleBinding `deployer`.

<details>
<summary>Hint</summary>

`kubectl create role` needs the resource with its group: `deployments.apps`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n rx-ci create sa pipeline
kubectl -n rx-ci create role deployer --verb=get,list,create,update --resource=deployments.apps
kubectl -n rx-ci create rolebinding deployer --role=deployer --serviceaccount=rx-ci:pipeline
```

</details>
