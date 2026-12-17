`runAsNonRoot: true` is a **check**, not a setting. If the image would run as root, the kubelet refuses to start the container. You still have to choose a user.
