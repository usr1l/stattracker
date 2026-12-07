# StatTracker

Read the daily NBA scoreboard in a local React dashboard or explore player statistics in a Python notebook. Select a game to see its score, game status, and last fetch time. The Flask backend serves the scoreboard, player game logs, and historical analysis endpoints. The dashboard refreshes the slate every minute and the selected game every 30 seconds.

## Run the dashboard

The dashboard lives on `dev`. Use Python 3.11, Node.js 22.12 or later, npm, and curl. From a fresh checkout:

```bash
git clone --branch dev https://github.com/usr1l/stattracker.git
cd stattracker
python3.11 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
npm ci
npm --prefix frontend ci
```

From the project root, start the API in one terminal and the dashboard in another:

```bash
npm run start:backend
```

```bash
npm run start:frontend:wait
```

Open [the dashboard](http://localhost:3000). The frontend waits for the [backend health endpoint](http://127.0.0.1:5001/health). The backend can take time on first launch while it refreshes the roster and builds historical data. If the frontend wait expires, let the backend finish and rerun the frontend command. Scores and player game logs need upstream network access.

To restart both services together, `npm run reset-dev` first terminates processes using ports 3000 and 5001. See the [backend guide](backend/README.md) for startup controls, SQLite data, and API routes.

## Use the notebooks

The same `.venv` runs [nba.ipynb](nba.ipynb). Open it in a notebook editor, select the project environment, and run cells from the repository root. This example looks up a player using the [included roster](players_csv/nba_players.csv):

```python
from app import nba_players, nba_statistics, nba_charts

player_id = nba_players.get_id_by_player_name("LeBron James")
print(player_id)  # 2544
```

With network access, pick a season and plot points, rebounds, and assists by game:

```python
logs = nba_statistics.get_player_statistics(
    player_id, seasons=["2023-24"], num_games=10
)
nba_charts.plot_game_logs_barchart(
    logs, cats=["PTS", "REB", "AST"], title="LeBron James: 2023-24"
)
```

![Example player statistics chart](readme/bar.png)

For career totals, use `nba_statistics.get_player_career_stats(player_id)`. For combined-stat tables, import `nba_analysis` from `app` and call `get_probability_table_combos` on that object with two players' logs. It compares games the players have in common. See the [statistics](get_statistics.py) and [analysis](analyze_tables.py) modules.
