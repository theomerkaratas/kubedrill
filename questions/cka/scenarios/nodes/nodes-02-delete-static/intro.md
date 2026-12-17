A **static Pod** is a manifest file in a directory that the kubelet watches. The kubelet runs it by itself and shows it in the API as `<name>-<node name>`.

Deleting the mirror Pod with kubectl does nothing lasting: the file is still there, so the kubelet brings it back.
