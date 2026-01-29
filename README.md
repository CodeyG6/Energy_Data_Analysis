Project: U.S. Electricity Price Analytics & AI Demand Scenario Modeling

End-to-end data analytics project using Python, PostgreSQL, Docker, and Power BI to analyze U.S. electricity prices and simulate the impact of AI data center demand growth.

Business Questions Answered:

1. How do electricity prices vary by state and sector?

2. Which states show the highest industrial prices?

3. How sensitive are prices to new AI data center demand?

4. Which regions may face the greatest cost pressure?

*Note: scenario modeling is illustrative based on historical data and not a forecast

Features:

- API ingestion pipeline from U.S. EIA Open Data API
- Dockerized PostgreSQL warehouse
- Star schema (fact +_dimension tables)
- SQL analytics and windows functions
- Power BI dashboards:
    - National price trends
    - State drilldownds
    - AI demand scenario modeling
- What-if parameters for load growth sensitivity

Tech Stack:

Python(requests, pandas)
PostgreSQL16 (in Docker)
SQL
Power BI
Docker Compose

*How to run locally*

// In terminal
docker compose up -d

// Create virtual environment
python -m venv .venv
./.venv\Scripts\activate
pip install -r python/requirements.txt

//Ingest
python python/fetch_eia_prices.py

//Execute SQL scripts in order inside Postgres, so:
sql/00_create_schema.sql
sql/01_load_dimensions.sql
etc...

// open report
powerbi/energy_prices.pbix
