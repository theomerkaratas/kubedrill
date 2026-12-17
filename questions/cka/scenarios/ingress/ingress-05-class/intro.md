A cluster can run several ingress controllers. An **IngressClass** names one, and an Ingress picks it:

```text
IngressClass internal  ──  controller: example.com/internal
        ▲
Ingress  ingressClassName: internal
```
