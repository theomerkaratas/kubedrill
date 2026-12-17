source /questions/_shared/learn.sh
check "The ConfigMap is a source" is vo15 pod/app '{.spec.volumes[?(@.name=="data")].projected.sources[*].configMap.name}' 'public'
check "The Secret is a source" is vo15 pod/app '{.spec.volumes[?(@.name=="data")].projected.sources[*].secret.name}' 'private'
