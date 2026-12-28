select * From dbo.Ecommerce_Sales_Data

--How have sales and revenue trends changed over time, and which months contribute the most to overall revenue?

Select Month(Order_Date) As Sales_Month, ROUND(SUM(Sales), 2)  As Revenue From dbo.Ecommerce_Sales_Data group by MONTH(Order_Date) order by Revenue Desc;

--Which products and categories generate the highest revenue, sales volume, and profit?

select Product_Name,ROUND(SUM(Sales), 2)  As Revenue,SUM(Quantity) as Sales_Volume, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by Product_Name order by ROUND(SUM(Sales), 2) Desc 

select Category,ROUND(SUM(Sales), 2)  As Revenue, SUM(Quantity) as Sales_Volume, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by Category order by ROUND(SUM(Sales), 2) Desc 

--Which products generate high revenue but low profit margins, and what factors contribute to this?

select Product_Name,ROUND(SUM(Sales), 2)  As Revenue, ROUND(SUM(Profit), 2) as Total_Profit, ROUND((SUM(Profit) * 100.0) / NULLIF(SUM(Sales), 0), 2) as Profit_Margin  From dbo.Ecommerce_Sales_Data group by Product_Name order by Profit_Margin

--How do different discount percentages affect sales revenue and profitability?

select Discount, ROUND(SUM(Sales), 2)  As Revenue, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by Discount order by Revenue, Total_Profit Desc

--Who are the top 10 highest-value customers based on total spending, order frequency, and revenue contribution?

select Top 10 Customer_Name,ROUND(SUM(Sales), 2)  As Spending, COUNT(Customer_Name) As Order_Frequency, ROUND(SUM(Profit), 2) as Revenue_Contribution From dbo.Ecommerce_Sales_Data group by Customer_Name order by Spending, Order_Frequency, Revenue_Contribution Desc

--Which regions and cities contribute the most to revenue and profit, and where are the growth opportunities?

select Region, ROUND(SUM(Sales), 2)  As Revenue, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by Region order by Revenue, Total_Profit Desc

select City, ROUND(SUM(Sales), 2)  As Revenue, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by City order by Revenue, Total_Profit Desc

--What seasonal patterns exist in customer purchasing behavior, and when does the business experience peak demand?
 
select 
Case
	When Month(Order_Date) In (11,12,1,2) Then 'Winter'
	When Month(Order_Date) In (3,4,5,6) Then 'Summer'
	When Month(Order_Date) In (7,8,9,10) Then 'Monsoon'
	Else 'Autumn'
End As Season, COUNT(*) as Purchasing_Count
From dbo.Ecommerce_Sales_Data Group by 
Case
	When Month(Order_Date) In (11,12,1,2) Then 'Winter'
	When Month(Order_Date) In (3,4,5,6) Then 'Summer'
	When Month(Order_Date) In (7,8,9,10) Then 'Monsoon'
	Else 'Autumn'
End
order by Purchasing_Count Desc


--Which payment methods are most popular, and how does revenue vary across different payment methods?

select Payment_Mode, ROUND(SUM(Sales), 2)  As Revenue From dbo.Ecommerce_Sales_Data group by Payment_Mode order by Revenue Desc

--How does business performance in 2025 compare with 2024 in terms of revenue, profit, and order volume?

select YEAR(Order_Date) as Performance_Date, ROUND(SUM(Sales), 2)  As Revenue, ROUND(SUM(Profit), 2) as Total_Profit, SUM(Quantity) as Sales_Volume From dbo.Ecommerce_Sales_Data where YEAR(Order_Date) > 2023 group by YEAR(Order_Date) order by Revenue Desc, Total_Profit, Sales_Volume

--Which combination of product category, region, and discount strategy delivers the highest profitability?

select Category, Region, Discount, ROUND(SUM(Profit), 2) as Total_Profit From dbo.Ecommerce_Sales_Data group by Category, Region, Discount order by Total_Profit Desc