Every change to a Deployment Pod template creates a revision, and the old ReplicaSets are kept. `kubectl rollout history` shows them and `kubectl rollout undo` returns to one.
