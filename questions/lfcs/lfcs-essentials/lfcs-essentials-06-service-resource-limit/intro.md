Limits of a service are set in its unit, not in `/etc/security/limits.conf`. A drop-in file in `/etc/systemd/system/<unit>.d/` changes a unit without editing it. `systemctl edit <unit>` creates one.
