# Recover from a bad deployment

Monitoring alerts that the application of Helm Release `vega-api` in Namespace `team-vega` has been unhealthy since the last change. The Release has been changed several times today.

1. Find out what is wrong
2. Roll the Release back to the **most recent revision that worked**
3. Make sure all Pods of the Release are running

<details>
<summary>Hint 1</summary>

Check the Pods to see the symptom, then the history of the Release. The newest revision which worked is not necessarily revision 1.

</details>

<details>
<summary>Hint 2</summary>

`helm history <release> -n <ns>`, `helm get values <release> -n <ns> --revision <n>`, `helm rollback <release> <n> -n <ns>`

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n team-vega get pods              # ImagePullBackOff
helm history vega-api -n team-vega

# Compare the revisions
helm get values vega-api -n team-vega --revision 3
helm get values vega-api -n team-vega --revision 2

helm rollback vega-api 2 -n team-vega --wait
kubectl -n team-vega get pods
```

Revision 3 introduced an image tag that doesn't exist. Revision 1 would also run, but it would throw away the good change from revision 2.

</details>
