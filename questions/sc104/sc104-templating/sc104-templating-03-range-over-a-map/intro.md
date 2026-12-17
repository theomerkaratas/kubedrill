`range $key, $value := .Values.map` walks over a map. ConfigMap values must be strings, so pipe them through `quote`: otherwise `true` or `3` renders as a boolean or a number.
