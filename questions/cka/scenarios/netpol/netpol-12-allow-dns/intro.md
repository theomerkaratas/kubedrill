A NetworkPolicy selects Pods, then lists what is **allowed**. Once a direction is listed in `policyTypes`, everything not allowed in that direction is denied.

The usual surprise after a deny-egress policy: names stop resolving. DNS uses port 53, over UDP and TCP.
