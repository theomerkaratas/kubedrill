Two files in `pki/` are different from the rest:

```text
sa.key   controller manager SIGNS ServiceAccount tokens with it
sa.pub   API server VERIFIES the tokens with it
```

No CA, no expiry date, not listed by `check-expiration`. They are a plain key pair.
