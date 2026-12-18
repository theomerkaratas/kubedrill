# Answer questions about a web server log

Use `/var/tmp/lfcs-logs/access.log`:

- Write the client address with the most requests, only the address, to `/root/lfcs-top-ip.txt`
- Write the number of requests that got a status of `5xx` (500 to 599) to `/root/lfcs-5xx.txt`

<details>
<summary>Hint</summary>

`awk '{print $1}' file | sort | uniq -c | sort -rn` ranks the clients. `awk '$9 ~ /^5/' file | wc -l` counts server errors.

</details>

<details>
<summary>Show solution</summary>

```bash
cd /var/tmp/lfcs-logs
awk '{print $1}' access.log | sort | uniq -c | sort -rn
awk '{print $1}' access.log | sort | uniq -c | sort -rn | awk 'NR==1{print $2}' > /root/lfcs-top-ip.txt
awk '$9 ~ /^5/' access.log | wc -l > /root/lfcs-5xx.txt
```

</details>
