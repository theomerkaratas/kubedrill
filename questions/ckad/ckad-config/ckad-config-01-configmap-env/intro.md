A **ConfigMap** holds configuration apart from the image. `envFrom` turns all its keys into environment variables, `env[].valueFrom.configMapKeyRef` picks one key and can give it another name.
