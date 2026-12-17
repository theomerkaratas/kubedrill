A **static Pod** is a manifest file in a directory that the kubelet watches. The kubelet runs it by itself and shows it in the API as `<name>-<node name>`.

In a kubeadm cluster the control plane itself runs this way.
