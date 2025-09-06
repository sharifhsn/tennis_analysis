# Tennis Momentum Analysis


This project demonstrates how to quantify psychological momentum in tennis using a probabilistic approach with conditional probability and Markov chains.


## Files


- **tennis_analysis.ipynb** – Jupyter notebook containing the full analysis code.
- **schema_minimal.sql** – SQL schema for the minimal dataset.
- **schema_rich.sql** – SQL schema for the richer dataset (points + shots).


## Setup Instructions (Windows + `uv`)


1. Install `uv`:


```powershell
irm https://astral.sh/uv/install.ps1 | iex
```


2. Create and activate a project environment:


```powershell
mkdir tennis_analysis
cd tennis_analysis
uv venv
.venv\Scripts\Activate.ps1
```


3. Install dependencies:


```powershell
uv pip install polars numpy seaborn matplotlib jupyterlab
```


4. Launch JupyterLab:


```powershell
jupyter lab
```


5. Open and run `tennis_analysis.ipynb`.

## Analysis Overview

The `tennis_analysis.ipynb` notebook performs a detailed analysis of the concept of momentum in tennis. The key steps of the analysis are:

1.  **Data Loading:** The analysis starts by loading point-by-point data for ATP matches from the `pbp_matches_atp_main_current.csv` file.

2.  **Data Parsing:** A custom parsing function is used to process the compact `pbp` (point-by-point) string format. This transforms the data into a structured format where each row represents a single point in a match, making it suitable for analysis.

3.  **Momentum Analysis:** The core of the analysis is the `analyze_momentum` function, which for a given player, calculates:
    *   **Baseline Win Probability:** The player's overall probability of winning a service point.
    *   **Conditional Win Probability:** The player's probability of winning the next point immediately after a key event, specifically an **Ace** or a **Double Fault**.
    *   **Statistical Significance:** A Chi-squared test is used to determine if the observed difference between the baseline and conditional probabilities is statistically significant (i.e., not due to random chance).

4.  **Results and Visualization:** The analysis is run for the top 5 players with the most matches in the dataset. The results, including the calculated probabilities and p-values, are displayed in a table. The notebook also generates bar charts to visualize the momentum effect for both Aces and Double Faults, comparing the baseline and conditional win probabilities for each player.
