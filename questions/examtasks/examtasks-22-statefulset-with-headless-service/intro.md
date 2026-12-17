A StatefulSet gives each Pod a fixed name (`db-0`, `db-1`), its own claim from `volumeClaimTemplates`, and a DNS name through a **headless Service** (`clusterIP: None`) named in `serviceName`.
