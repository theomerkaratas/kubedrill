Containers in one Pod can share an `emptyDir`. A sidecar that tails a file from it makes the log available to `kubectl logs`, and the main container does not need to know.
