CoreDNS is configured by the Corefile in a ConfigMap. The `hosts` plugin answers for static names, and needs `fallthrough` or it swallows every other query.
