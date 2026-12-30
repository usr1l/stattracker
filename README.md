# StatTracker

StatTracker is a Python-based NBA statistics and analysis toolkit for exploring player performance, comparing historical game data, and identifying trends across seasons.

Analyze individual players or compare multiple players across games they played together. Filter performances by opponent, season, home or away games, and specific statistical thresholds.

Explore questions such as how frequently a player records a double-double, how their scoring changes against a particular opponent, or how often two teammates reach a combined scoring total.

Use interactive Jupyter notebooks to customize your analysis, calculate historical frequencies, and visualize results through charts and tables.

StatTracker includes historical datasets for offline analysis and retrieves additional player statistics directly from NBA Stats through [nba_api](https://github.com/swar/nba_api).

![Luka Dončić game-by-game statistics](https://raw.githubusercontent.com/usr1l/stattracker/main/readme/bar.png)

The `main` branch contains the notebooks and analysis helpers. For the React dashboard, Flask API, and daily NBA scoreboard, use the [dashboard setup on the dev branch](https://github.com/usr1l/stattracker/blob/dev/README.md).

## Open a notebook

From a terminal with Python 3.9 available, run:

```bash
git clone https://github.com/usr1l/stattracker.git
cd stattracker
python3.9 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

Open [nba.ipynb](nba.ipynb) in a notebook editor, select `.venv` as the kernel, and run cells from the repository root. The import below reads the included CSV. Lookups use a case-insensitive substring and return the first match, so use the player's full name.

```python
from app import nba_players, nba_statistics, nba_charts

player_id = nba_players.get_id_by_player_name("LeBron James")
print(player_id)  # 2544
```

To chart ten games from a specific season, run the following with network access:

```python
logs = nba_statistics.get_player_statistics(
    player_id, seasons=["2023-24"], num_games=10
)
nba_charts.plot_game_logs_barchart(
    logs, cats=["PTS", "REB", "AST"], title="LeBron James: 2023-24"
)
```

## Explore the data

- Refresh the local player directory by calling `get_players.get_nba_players_csv()` from the project root. This replaces [the saved player list](players_csv/nba_players.csv).
- Retrieve career totals with `nba_statistics.get_player_career_stats(player_id)`. The [statistics module](get_statistics.py) also supports filtering logs by opponent, venue, and stat thresholds.
- Compare two players in games they both played with `nba_analysis.get_probability_table_combos([logs_a, logs_b])`, after importing `nba_analysis` from `app`. Each percentage describes the selected historical games. See the [analysis methods](analyze_tables.py).

![Example table of historical combined-stat frequencies](readme/image.png)
