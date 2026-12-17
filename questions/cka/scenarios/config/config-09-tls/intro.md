Certificates for Ingress and Gateways live in a Secret of type `kubernetes.io/tls`, which always has the same two keys: `tls.crt` and `tls.key`. kubectl builds it for you.
