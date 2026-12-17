A **static Pod** is a manifest file in a directory that the kubelet watches. The kubelet runs it by itself and shows it in the API as `<name>-<node name>`.

`kubectl edit` on a mirror Pod changes nothing. You edit the file, and the kubelet replaces the Pod.
