# Credit Card Fraud Detection 

## Project Overview
A SQL project that analyzes real world credit card transaction data
to detect fraudulent patterns using PostgreSQL. The dataset contains
284,807 transactions from European cardholders in September 2013.

## Tech Stack
- **Database:** PostgreSQL
- **Tool:** pgAdmin 4
- **Language:** SQL
- **Dependencies:** See `requirements.txt`

## Project Structure
```
├── src/
│   ├── create_tables.sql     # Table creation script
│   └── analysis_queries.sql  # Fraud detection queries
├── data/
│   └── README.md             # Dataset download instructions
├── README.md                  # Project documentation
├── requirements.txt           # Project dependencies
└── LICENSE
```

## Dataset
Real world credit card transactions dataset from Kaggle.
- **Source:** Kaggle - Credit Card Fraud Detection by MLG-ULB
- **Size:** 284,807 transactions
- **Fraud transactions:** 492 (0.17%)
- **Features:** Time, V1-V28 (anonymized), Amount, Class
- See `data/README.md` for download instructions

## Analysis Performed
1. Total transactions vs fraud transactions overview
2. Fraud vs legitimate amount comparison
3. Top 10 highest fraud transactions by amount
4. Fraud patterns by time of day
5. High value fraud transactions analysis
6. Fraud transactions ranked by amount using window function

## Key Insights
- Only 0.17% of transactions are fraudulent
- Fraud transactions have higher average amount than legitimate ones
- Night time has the highest fraud percentage
- Highest single fraud transaction is significantly above average

## How to Run
1. Install PostgreSQL and pgAdmin 4
2. Create a database called `credit_card_fraud`
3. Download dataset from Kaggle (see `data/README.md`)
4. Import CSV using pgAdmin Import/Export or COPY command
5. Run `src/create_tables.sql` to create the table
6. Run `src/analysis_queries.sql` to see the analysis