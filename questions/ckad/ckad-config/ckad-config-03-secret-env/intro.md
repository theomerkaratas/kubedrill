A **Secret** looks like a ConfigMap, but its values are meant for credentials. Pods read it through `secretKeyRef` for single keys, or `envFrom.secretRef` for all of them.
