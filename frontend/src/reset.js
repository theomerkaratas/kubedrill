// What the page forgets when the cluster is reset: which scenarios were prepared, that the open one is ready,
// and the terminals of the old cluster. Only once the backend has accepted the reset. A refused one (the
// environment is busy: a setup, a start or a cleanup is running) changes nothing, so the page stays as it
// was and the cluster as it is. Returns whether the reset was accepted.
export function afterReset(reply, forget) {
  if (!reply?.ok) return false;
  forget();
  return true;
}
