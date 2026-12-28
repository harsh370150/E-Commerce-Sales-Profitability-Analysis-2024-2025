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