# Pitch jury scoring

A single-page scoring tool for startup pitch sessions. Three jurors grade each startup from 1 to 5 on eight criteria (problem, solution, market, business model, traction, competition and edge, team, pitch and ask). The master scoreboard ranks startups live, out of 120.

- `index.html` is the whole app. Open `#juror-1`, `#juror-2`, `#juror-3` or `#master`.
- Scores are stored in Supabase (`pitch_startups`, `pitch_scores`). Run `supabase/schema.sql` once to create the tables.
- Each juror can leave notes per startup; the master sees them under that startup.
- The page has no login. Anyone with the link can score and edit startups.
