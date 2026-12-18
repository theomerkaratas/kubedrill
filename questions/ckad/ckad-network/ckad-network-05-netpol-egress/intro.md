A policy with `policyTypes: [Egress]` restricts what the selected Pods may **send**. Everything not listed is blocked, DNS included, so name lookups need their own rule: port 53 over UDP and TCP.
