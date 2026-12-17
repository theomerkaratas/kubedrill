`PATCH` sends only the change. The API server also needs to know **what kind** of patch it is, and that is told in the Content-Type:

```text
Content-Type: application/merge-patch+json
Body:         {"data": {"color": "green"}}     only this changes
```
