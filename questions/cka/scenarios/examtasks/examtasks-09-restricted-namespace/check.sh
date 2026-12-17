source /questions/_shared/constraint.sh
up "ledger-sync is running" banking deploy/ledger-sync
frozen "The Namespace labels were not touched" t09n namespace/banking default '{.metadata.uid} {.metadata.labels}'
frozen "Image and command are unchanged" t09d deploy/ledger-sync banking '{.spec.template.spec.containers[*].image} {.spec.template.spec.containers[*].command}'
