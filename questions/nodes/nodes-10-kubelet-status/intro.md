The kubelet is not a Pod. It is a systemd service, and you debug it as one:

```text
systemctl status kubelet
systemctl is-enabled kubelet    will it start after a reboot?
journalctl -u kubelet           its logs
```
