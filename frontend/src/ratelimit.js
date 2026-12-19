// "Try again in 12 minutes", from a Retry-After header in seconds (null when it is missing or odd).
export function waitText(retryAfter) {
  const secs = Number.parseInt(retryAfter, 10);
  if (!Number.isFinite(secs) || secs < 1) return '';
  if (secs < 60) return `${secs} second${secs === 1 ? '' : 's'}`;
  const mins = Math.ceil(secs / 60);
  return `${mins} minute${mins === 1 ? '' : 's'}`;
}

// The message for a 429 from the auth service.
export function tooManyMessage(retryAfter) {
  const wait = waitText(retryAfter);
  return `Too many attempts. ${wait ? `Try again in ${wait}.` : 'Wait a moment and try again.'}`;
}
