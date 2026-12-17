When the chart author cannot know the keys, the value is a map and the template prints it with `toYaml`. `{{- with .Values.x }}` skips the whole block when the map is empty.
