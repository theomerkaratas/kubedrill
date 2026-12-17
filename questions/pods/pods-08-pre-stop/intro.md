When a Pod is deleted, `preStop` runs first, then the process gets SIGTERM. Both have to fit into `terminationGracePeriodSeconds`.
