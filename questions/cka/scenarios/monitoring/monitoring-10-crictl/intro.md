If the API server is down, `kubectl` is useless, but the containers are still there. **crictl** talks to the container runtime directly:

```text
crictl ps                  running containers on THIS node
crictl ps -a               including dead ones
crictl logs <container-id>
```

Practise it now, while everything works.
