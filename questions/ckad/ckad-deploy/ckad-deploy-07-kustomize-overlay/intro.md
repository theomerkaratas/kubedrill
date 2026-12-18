**Kustomize** changes plain YAML without templates. An overlay is a directory whose `kustomization.yaml` lists a base and the transformations to apply. `kubectl apply -k <dir>` builds and applies it.
