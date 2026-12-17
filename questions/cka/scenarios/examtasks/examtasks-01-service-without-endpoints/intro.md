When a Service does not answer, compare three things: its selector, the labels on the Pods, and its `targetPort`. An empty EndpointSlice almost always means the first two disagree.
