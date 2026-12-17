// Phones and tablets. iPadOS asks for desktop sites with a Mac user agent, so a "Mac"
// with a touchscreen counts too. The window size doesn't: a narrow desktop window is desktop.
export function isMobileDevice(nav = navigator) {
  const ua = nav.userAgent || '';
  return /Android|iPhone|iPad|iPod|Mobi/i.test(ua) || (/Macintosh/.test(ua) && nav.maxTouchPoints > 1);
}
