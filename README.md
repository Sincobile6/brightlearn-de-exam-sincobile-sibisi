# <strong>BrightLearn Store</strong>   


# 1. Project Overview
BrightLearn is a South African retail chain operating five stores across the country, located in Sandton, Cape Town, Umhlanga, Pretoria, and Gqeberha. The business sells products across five categories and operates a three-tier customer loyalty programme: Bronze, Silver, and Gold. Each store uses its own Point-of-Sale (POS) system to record customer transactions.

# 2. Business Problem
BrightLearn's sales data is stored in a single flat file containing transaction, customer, product, and store information. The data is poorly structured, inconsistently formatted, and contains data quality issues.
This prevents the Business Intelligence team from generating reliable reports and providing meaningful insights to management.
The business requires a structured data warehouse to support informed decisions regarding sales, inventory, customer retention, and store performance.

# 3. Tools and Technologies
•	SQL Server Management Studio (SSMS): Used to manage the database and develop and execute SQL scripts and to do analytical queries.
•	SSIS: Used for data cleaning, transformation, data warehouse development, andto execute the ETL pipeline.
•	GitHub: used for version control.

# 4. Project Architecture
The project follows a three-layer data processing approach:
CSV Source Data
(Raw retail transaction data)
                             ↓
Staging Layer (stg)
(Stores raw data from the CSV file)
                             ↓
Data Cleaning & Transformation
(Identifies and resolves data quality issues)
                            ↓
Clean Layer
(Stores cleaned and standardised data)
                            ↓ 
Data Warehouse (DWH)
(Stores structured data in 6 dimension tables and 1 fact table)
                           ↓
Analytical Quering
(query the data to extract important business information thus to drive business decisions)
# 5. ETL Process
The project implements an ETL pipeline using SQL Server and SSMS to process raw retail transaction data through three stages (Medallion Architecture):
1.	Staging Layer (stg): Raw CSV data is loaded into staging tables on the staging database.
2.	Cleaning Layer (clean): Data is cleaned and transformed before being stored in clean dimension and transaction tables on the staging database.
3.	Data Warehouse Layer (dwh): Cleaned data is loaded into the final dimension tables and transaction fact table on the data warehouse database.
This process ensures that data is structured, consistent, and standardized for analytical querying.


# 6. Data Quality Assessment
A data quality assessment was performed on the raw CSV dataset to identify inconsistencies and missing values before loading the data into the data warehouse.

The assessment identified issues involving:
•	Inconsistent date formats.
•	Negative transaction amounts.
•	Inconsistent data types.
•	Missing customer information.
•	Inconsistent text casing.
Other fields, including payment methods, transaction discounts, product details, store details, and supplier information, were found to be clean.
The identified issues were evaluated and addressed during the data cleaning and transformation process. 

# 7. Business Recommendations
Based on the insights generated from the data warehouse and analytical queries, the following recommendations can help BrightLearn improve business performance and support informed decision-making:
1. Improve Sales Performance: Identify top-performing products and categories and prioritise their availability across stores. Use monthly revenue trends to identify periods of declining sales and develop targeted promotional strategies.
2. Optimise Inventory Management: Monitor products approaching or falling below their reorder thresholds. Implement timely restocking strategies to reduce stock shortages and ensure that high-demand products remain available.
3. Strengthen Customer Retention: Identify inactive loyalty customers and introduce targeted promotions, personalised offers, and loyalty incentives to encourage repeat purchases.
4. Reward High-Value Customers: Use customer spending patterns to identify top loyalty customers and introduce rewards or exclusive benefits to maintain their engagement and encourage continued spending.
5. Improve Store Performance: Compare revenue and sales trends across the five stores to identify high-performing and underperforming locations. Use these insights to improve sales strategies and address differences in store performance.
6. Monitor Business Performance: Use regular analytical reporting to track key performance indicators (KPIs), including total revenue, monthly revenue growth, average transaction value, and product sales. This will help management monitor progress and identify areas requiring attention.
   
# 8. Conclusion
The BrightLearn Store project demonstrates the development of a structured data warehouse solution to address data quality, data management, and reporting challenges within a retail environment. Overall, the solution enables BrightLearn store to transform raw transactional data into meaningful business insights, supporting data-driven decision-making and improved operational efficiency.
