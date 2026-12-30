# StatTracker

StatTracker is a Python-based NBA statistics and analysis toolkit for exploring player performance, comparing historical game data, and identifying trends across seasons.

Analyze individual players or compare multiple players across games they played together. Filter performances by opponent, season, home or away games, and specific statistical thresholds.

Explore questions such as how frequently a player records a double-double, how their scoring changes against a particular opponent, or how often two teammates reach a combined scoring total.

Use interactive Jupyter notebooks to customize your analysis, calculate historical frequencies, and visualize results through charts and tables.

StatTracker includes historical datasets for offline analysis and retrieves additional player statistics directly from NBA Stats through [nba_api](https://github.com/swar/nba_api).

![Luka Dončić game-by-game statistics](https://raw.githubusercontent.com/usr1l/stattracker/main/readme/bar.png)

## Features

- Search for NBA players by name.
- Retrieve career statistics and individual game logs.
- Filter performances by season, opponent, and location.
- Analyze scoring, rebounds, assists, steals, and blocks.
- Compare multiple players across shared games.
- Visualize statistics with charts and tables.

## Getting started

Install Python 3.9 and Git.

```bash
git clone https://github.com/usr1l/stattracker.git
cd stattracker
python3.9 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
```

Open [nba.ipynb](https://github.com/usr1l/stattracker/blob/main/nba.ipynb) in Jupyter or VS Code and select `.venv` as your Python environment.

## Example analysis

How often did Luka Dončić score at least 30 points in his final 10 games of the 2024 NBA playoffs?

Run the following example using the included historical data.

```python
import pandas as pd
from app import nba_analysis

games = pd.read_csv("players_csv/mavericks/luka.csv").head(10)

_, count, total, _ = nba_analysis.get_cats_probability(
    games, pts=30
)

print(f"{count} of {total} games")
```

Output

```text
6 of 10 games
```

Add a minimum of 10 rebounds by changing the filter.

```python
nba_analysis.get_cats_probability(games, pts=30, reb=10)
```

Dončić recorded at least 30 points and 10 rebounds in four of those games.

## Retrieving player statistics

Look up a player and retrieve their game logs for a specific season.

```python
from app import nba_players, nba_statistics

player_id = nba_players.get_id_by_player_name("LeBron James")

logs = nba_statistics.get_player_statistics(
    player_id,
    seasons=["2023-24"],
    num_games=10
)

logs[["GAME_DATE", "MATCHUP", "PTS", "REB", "AST"]]
```

The included player directory and historical CSV files work offline. Retrieving additional statistics requires internet access through [nba_api](https://github.com/swar/nba_api).

## Dashboard

A web dashboard is currently under development using React and Flask.

The dashboard supports daily NBA scores, individual game details, and automatic score updates.

See the [development branch](https://github.com/usr1l/stattracker/tree/dev) for installation instructions.

## Built with

- Python
- pandas
- NumPy
- Matplotlib
- Jupyter Notebook
- nba_api
