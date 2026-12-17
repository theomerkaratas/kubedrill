A static Pod is defined by a file on the node. The API only sees a mirror of it, named `<name>-<node>`, but a Service selects it by label like any other Pod.
