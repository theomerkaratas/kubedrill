Helm has no server and no database. So how does `helm history` know what you did last week?

It writes it **into the cluster, as Secrets**, in the Namespace of the release. One Secret per revision:

```text
helm install  ──▶  sh.helm.release.v1.ledger.v1
helm upgrade  ──▶  sh.helm.release.v1.ledger.v2
helm upgrade  ──▶  sh.helm.release.v1.ledger.v3   ◀── current
                                      │      └─ revision
                                      └─ release name
```

Each Secret holds the chart, the values and the rendered YAML of that moment. That is why a rollback is possible, and why deleting these Secrets makes Helm forget the release even though the app keeps running.
