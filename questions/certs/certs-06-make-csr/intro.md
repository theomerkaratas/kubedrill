A new user starts with two files:

```text
openssl genrsa -out nina.key 2048
openssl req -new -key nina.key -subj "/CN=nina/O=developers" -out nina.csr
                                     └ user   └ group
```

Kubernetes reads the **CN as the user name** and **O as the group**.
