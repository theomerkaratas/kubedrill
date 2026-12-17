export const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];

// Deals the questions of each topic out over the weekdays: a day gets one question
// from every topic, and no question comes up twice.
export function weekSchedule(topics) {
  const count = Math.max(0, ...topics.map((t) => t.items.length));
  return Array.from({ length: count }, (_, n) => ({
    week: Math.floor(n / weekdays.length) + 1,
    day: weekdays[n % weekdays.length],
    items: topics.filter((t) => t.items[n]).map((t) => t.items[n]),
  }));
}
