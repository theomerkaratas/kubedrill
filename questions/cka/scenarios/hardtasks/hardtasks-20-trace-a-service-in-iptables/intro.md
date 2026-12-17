For a ClusterIP Service kube-proxy writes a `KUBE-SVC-*` chain that jumps to one `KUBE-SEP-*` chain per endpoint, each of which DNATs to a Pod IP.
