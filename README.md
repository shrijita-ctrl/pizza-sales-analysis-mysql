# 🍕 Pizza Sales Analysis Using MySQL

## Project Overview
This project analyses pizza sales data using MySQL 8.0 to identify revenue trends, customer ordering patterns, and product performance.

## Technologies Used
- MySQL 8.0
- MySQL Workbench
- SQL

## Dataset
The project contains four CSV files:
- `orders.csv` – Order IDs, dates, and times.
- `order_details.csv` – Order items and quantities.
- `pizzas.csv` – Pizza sizes and prices.
- `pizza_types.csv` – Pizza names, categories, and ingredients.

## SQL Analysis
### Basic Analysis
- Total revenue and total orders
- Total pizzas sold
- Average order value
- Daily and monthly order trends
- Revenue by pizza category
- Top 5 best-selling pizzas

### Advanced Analysis
- Bottom 5 least-selling pizzas
- Revenue by pizza size
- Hourly order distribution
- Category-wise revenue contribution

## Key Business Insights
- **Total Revenue:** ₹817,860.05
- **Average Order Value:** ₹38.31
- **Top Revenue Category:** Classic (26.91%)
- **Best-Selling Pizza:** The Classic Deluxe Pizza (2,453 units)
- **Highest Revenue-Generating Size:** Large (L)
- **Busiest Ordering Day:** Friday (3,538 orders)
- **Peak Ordering Hour:** 12 PM (2,520 orders)

## SQL Concepts Used
- SELECT, WHERE
- JOIN operations
- Aggregate functions (SUM, COUNT)
- GROUP BY and ORDER BY
- Subqueries
- DISTINCT and LIMIT
- Date and time functions
- ROUND

## Project Structure
```text
Pizza-Sales-Analysis/
├── dataset/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_data_exploration.sql
│   ├── 03_basic_analysis.sql
│   └── 04_advanced_analysis.sql
└── README.md
```

## How to Run
1. Install MySQL Server 8.0 and MySQL Workbench.
2. Execute `01_create_database.sql`.
3. Import the four CSV files into their respective tables.
4. Execute the remaining SQL scripts in numerical order.

## Conclusion
This project demonstrates the use of SQL for analysing sales data, identifying business trends, and generating insights into product performance and customer ordering patterns.

**Database:** MySQL 8.0  
**Language:** SQL
