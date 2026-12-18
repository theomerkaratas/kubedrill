A **NodePort** Service opens the same port on every node (default range 30000-32767) and forwards it to the Service. Without a value Kubernetes picks the port, a fixed one is set in `nodePort`.
