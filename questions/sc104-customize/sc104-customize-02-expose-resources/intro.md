Structured values such as `resources` are passed through as a whole: `{{- toYaml .Values.resources | nindent N }}`, where `N` is the indentation the block needs in the manifest.
