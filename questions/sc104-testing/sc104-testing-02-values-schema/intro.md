A chart can ship `values.schema.json`. Helm validates the final values against it on `lint`, `template`, `install` and `upgrade`, which catches wrong types before anything reaches the cluster.
