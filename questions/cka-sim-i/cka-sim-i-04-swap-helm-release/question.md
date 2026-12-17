# Replace a Helm release with a new chart

Release `newsletter-v1` is deployed with Helm in Namespace `i-news`. The team wants to replace it with the chart in `/course/sim-i/4/next-release`.

Inspect the chart, validate it with `helm` (something in it is wrong) and install it as release `newsletter-v2` in the same Namespace. After that has succeeded, uninstall `newsletter-v1`.

<details>
<summary>Hint</summary>

`helm lint <dir>`, then read the file it complains about.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-i/4/next-release
cat > $d/Chart.yaml <<'EOF'
apiVersion: v2
name: hello
version: 2.0.0
EOF
helm lint $d
helm install newsletter-v2 $d -n i-news
helm uninstall newsletter-v1 -n i-news
```

</details>
