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
