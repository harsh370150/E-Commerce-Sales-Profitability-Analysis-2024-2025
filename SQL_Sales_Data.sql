select * From dbo.Ecommerce_Sales_Data

--How have sales and revenue trends changed over time, and which months contribute the most to overall revenue?

Select Month(Order_Date) As Sales_Month, ROUND(SUM(Sales), 2)  As Revenue From dbo.Ecommerce_Sales_Data group by MONTH(Order_Date) order by Revenue Desc;