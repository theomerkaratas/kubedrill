Editing `/etc/hosts` inside a container is lost on restart, because the kubelet writes that file. The way to add entries is `hostAliases`.
