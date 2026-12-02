@echo off
REM One-click start for the Fuel Inventory Dashboard (Windows).
REM Put this file in the same folder as app.py, then double-click it.

echo Installing required packages (first time only, needs internet)...
python -m pip install -r requirements.txt

if not exist data\fuel_inventory.csv (
    echo Making sample data...
    python generate_data.py
)

echo Starting the dashboard...
python -m streamlit run app.py
pause
