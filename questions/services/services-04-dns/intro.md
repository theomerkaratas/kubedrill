CoreDNS gives every Service a name:

```text
web                              from a Pod in the same Namespace
web.shop                         from any Namespace
web.shop.svc.cluster.local       the full name
└┬┘ └┬─┘
 │   Namespace
 Service
```
