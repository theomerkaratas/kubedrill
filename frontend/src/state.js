// What the modules of the question pages share. `app` holds what is loaded and what is open; the
// router is filled in by questions.js, so a view can ask for a page without importing the router.
export const app = {
  questions: [], // every question, in the order of questions/index.json, then the quiz, then a Review session
  categories: [], // the topics they are grouped in
  current: null, // the open question
  request: 0, // counts what was asked of the server for the open page: a late answer is dropped
  openedAt: Date.now(), // when the open question was opened
  renamed: new Map(), // the URL a renamed question used to have -> its URL now
  retrying: new Set(), // questions opened from Review: shown unanswered, the old answer kept until a new one
};

export const router = {
  route() {}, // show the page of the address
  open(question) {}, // go to a question
};

export const listeners = [];
export const onQuestionChange = (fn) => listeners.push(fn);
// Called when the task of a scenario is revealed: on "Next", or right away if it has no intro.
export const startListeners = [];
export const onScenarioStart = (fn) => startListeners.push(fn);
