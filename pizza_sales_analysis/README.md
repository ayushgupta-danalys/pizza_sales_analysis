# Pizza Sales SQL Data Analysis



**Project Overview**



This project analyzes pizza sales data to understand product performance, customer ordering behavior, and sales trends across different cities and time periods. The analysis was performed using SQL after cleaning the raw dataset to ensure data quality and accuracy.



The goal of this project is to extract meaningful business insights from transactional sales data and provide recommendations that could help improve revenue and operational efficiency.



Dataset



The dataset contains approximately ~3,500 records of pizza orders and includes the following information:



Order ID

Order Date and Time

City

Pizza Name

Pizza Category

Pizza Size

Quantity Ordered

Unit Price

Discount Percentage

Delivery Type

Customer Rating

Preparation Time

Delivery Time



Two versions of the dataset are included:



datasets/pizza\_sales\_raw.csv

datasets/pizza\_cleaned.csv



**Data Cleaning**



Before performing the analysis, several data cleaning steps were applied to improve data quality.



Key cleaning steps include:



* Removed duplicate records
* Standardized date formats
* Removed invalid quantities (0 or negative values)
* Handled missing delivery time values
* Standardized categorical fields such as payment method and pizza category
* Capped invalid discount percentages



These steps ensured the dataset was reliable for further analysis.



**Business Questions**



This project aims to answer the following key business questions:



Which pizza(name wise) generates the highest revenue?

Which pizza category generates the highest revenue?

Which cities generate the most orders and revenue?

What are the peak ordering hours?

Which pizza size sells the most?

Do discounts increase sales?

How does revenue change over different months?

What is the total revenue lost due to discounts?



**Key Analysis Performed**



The following analyses were conducted using SQL:



Revenue by pizza name

Category-wise revenue analysis

City-wise order volume and revenue

Peak hour analysis

Highest selling pizza size

Discount impact on sales

Monthly revenue trend

Average Order Value (AOV)

Total discount loss



SQL queries used for the analysis are available in:



sql/analysis\_queries.sql



**Key Insights**



Some important insights from the analysis include:



* Peri Peri Chicken generated the highest revenue among all pizza varieties.
* Indore recorded the highest number of orders, followed closely by Delhi.
* Pizza demand peaks during lunch (12–2 PM) and dinner (6–9 PM) hours.
* Medium and Large pizzas account for the majority of total sales.
* Discounts significantly increase order volume but have minimal impact on average order value.
* Total discount loss represents a very small portion of total revenue, indicating controlled promotional strategies.



**Business Recommendations**



Based on the analysis, the following recommendations can help improve business performance:



* Promote top-selling pizzas such as Peri Peri Chicken and Pepperoni through marketing campaigns.
* Increase staffing and delivery capacity during peak ordering hours.
* Introduce combo deals or bundle offers to increase average order value.
* Use targeted discounts during low-demand periods instead of applying discounts broadly.



**Project Report**



A detailed report containing insights and recommendations can be found here:



report/Insights From Cleaned PIZZA SALES Data.pdf



**Tools Used**



SQL

CSV dataset

Data cleaning and exploratory data analysis techniques



**Project Structure**



**pizza-sales-sql-analysis**



datasets

&nbsp;  pizza\_sales\_raw.csv

&nbsp;  pizza\_cleaned.csv

sql

&nbsp;  data\_cleaning.sql

&nbsp;  analysis\_queries.sql

report

&nbsp;  Insights From Cleaned PIZZA SALES Data.pdf│

README.md





**Conclusion**



This project demonstrates how SQL can be used to clean, analyze, and extract business insights from sales data. The analysis highlights customer ordering patterns, product performance, and operational opportunities that can help businesses make data-driven decisions.





