A Secret mounted as a volume appears as files. The volume's `defaultMode` sets their permissions (octal in YAML, `0400` = read for the owner only). Secret volumes are always `readOnly`.
