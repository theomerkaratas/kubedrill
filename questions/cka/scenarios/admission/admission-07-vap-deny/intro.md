A **ValidatingAdmissionPolicy** is an admission rule written in YAML, with the condition in CEL. No webhook, no extra server. It has two parts:

```text
ValidatingAdmissionPolicy          the rule
ValidatingAdmissionPolicyBinding   where it applies, and whether it Denies, Warns or Audits
```

The same policy can be introduced gently with `Warn`, and made strict later with `Deny`.
