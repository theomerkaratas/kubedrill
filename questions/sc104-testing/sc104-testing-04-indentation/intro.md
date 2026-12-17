When a template produces invalid YAML, `helm template --debug` prints the output anyway, so you can see it. A very common cause is `indent` or `nindent` with the wrong number.
