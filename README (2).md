# Fuel Inventory Dashboard

**Analysis of Fuel Inventory Patterns and Stock Levels in Gasoline Stations Using Data Mining**

An interactive Streamlit dashboard that uses classification (Random Forest) and clustering (K-Means) to study fuel stock levels and help station managers decide when and how much to order.

## Files

| File | What it does |
| --- | --- |
| `app.py` | The Streamlit dashboard (run this file) |
| `rules.py` | Business rules: stock status (Low / Normal / Overstock) and recommendations |
| `generate_data.py` | Makes fake sample data for testing |
| `requirements.txt` | List of Python packages to install |
| `run_app.bat` | Windows one-click start (installs packages and runs the app) |
| `README.md` | This guide |

Keep `app.py`, `rules.py`, and `requirements.txt` in the **same folder**. Name the main file exactly `app.py` (not `app (2).py`).

## Quick start (Windows)

Double-click `run_app.bat`. The first time needs internet to install the packages.

## How to run (step by step)

1. Install Python 3.9 or newer.
2. Open Command Prompt in the project folder.
3. Install the packages:

   ```
   python -m pip install -r requirements.txt
   ```

4. Make the sample data (skip this if you have your own CSV):

   ```
   python generate_data.py
   ```

5. Start the dashboard:

   ```
   python -m streamlit run app.py
   ```

## Use your own data

Upload a CSV file in the left panel. It must have these columns:

`Date, Station, FuelType, BeginningStock, Deliveries, Sales, EndingStock, ReorderLevel`

- Dates should look like `2026-01-31`.
- Stock and sales are in liters.
- Hide or code real station names if the owners ask you to.

## Change the stock rules

Open `rules.py`:

- **Low:** ending stock is below the reorder level.
- **Overstock:** ending stock is more than 3 times the reorder level (change `OVERSTOCK_MULTIPLIER`).
- **Normal:** everything else.

## Put it online (Streamlit Community Cloud)

1. Upload all files to a GitHub repository. Include the `data` folder if you want the sample data.
2. Make sure `requirements.txt` is in the main folder of the repository.
3. Go to https://share.streamlit.io and sign in with GitHub.
4. Choose your repository, set the main file to `app.py`, and click Deploy.

## Common problems

| Problem | Fix |
| --- | --- |
| `ModuleNotFoundError: plotly` (or another package) | Run `python -m pip install -r requirements.txt`. On Streamlit Cloud, check `requirements.txt` is uploaded, then Manage app > Reboot app. |
| `No data found` | Run `python generate_data.py`, or upload your CSV in the left panel. |
| `Your file is missing these columns` | Rename your CSV columns to match the list in "Use your own data". |
| `No module named rules` | Put `rules.py` in the same folder as `app.py`. |
| `streamlit` is not recognized | Use `python -m streamlit run app.py` instead. |

## Note

The sample data is fake. Replace it with real, approved station records before your defense.
