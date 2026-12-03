# Daily Color Challenge

A Wordle-style daily color-guessing game. Everyone gets the same five items each day.

- `daily-color-challenge.html`: the game (edit this)
- `build.js`: run `node build.js` to regenerate `index.html`
- `index.html`: standalone page for static hosting
- `leaderboard.sql`: run once in a Supabase project's SQL editor, then set `LB_URL` and `LB_KEY` near the leaderboard code in `daily-color-challenge.html` and rebuild. The leaderboard stays hidden until both are set.
