The schema of a CRD is enforced by the API server:

```text
retentionDays:
  type: integer
  minimum: 7        ◀── anything lower is refused on create and update
```
