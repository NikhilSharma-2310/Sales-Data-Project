--Compare sales and orders using single chart
Select 
	OrderMonth,
	sum(Amount) as Amount,
	count(Order_id) as OrderCount
from dbo.salesdata 
group by OrderMonth 
order by
	Case
		When OrderMonth = 'Jan' Then 1
		When OrderMonth = 'Feb' Then 2
		When OrderMonth = 'Mar' Then 3
		When OrderMonth = 'Apr' Then 4
		When OrderMonth = 'May' Then 5
		When OrderMonth = 'Jun' Then 6
		When OrderMonth = 'Jul' Then 7
		When OrderMonth = 'Aug' Then 8
		When OrderMonth = 'Sep' Then 9
		When OrderMonth = 'Oct' Then 10
		When OrderMonth = 'Nov' Then 11
		When OrderMonth = 'Dec' Then 12
	End;

--Who purchased more men or women

With GenderCount as (
	Select Gender,
	count(Order_id) as TotalOrders
	from dbo.salesdata
	group by Gender
)
Select Gender,
	Round((TotalOrders * 100.0) / Sum(TotalOrders) Over(), 2) As OrderPercent
From GenderCount


--what are different order status
with Delivered as(
	Select 
		OrderMonth,
		count(OrderStatus) as Delivered
	from dbo.salesdata
	where OrderStatus = 'Delivered'
	Group by OrderMonth
),
Cancelled as(
	Select
		OrderMonth,
		count(OrderStatus) as Cancelled
	from dbo.salesdata
	where OrderStatus = 'Cancelled'
	Group by OrderMonth
),
Returned as(
	Select 
		OrderMonth,
		count(OrderStatus) as Returned
	from dbo.salesdata
	where OrderStatus = 'Returned'
	Group by OrderMonth
)

Select D.Ordermonth as OrderMonth, D.Delivered as Delivered, C.Cancelled as Cancelled, R.Returned
From
	Delivered as d
	join Cancelled as C on D.OrderMonth = C.OrderMonth
	Join Returned as R on D.OrderMonth = R.OrderMonth
order by
	Case
		When D.OrderMonth = 'Jan' Then 1
		When D.OrderMonth = 'Feb' Then 2
		When D.OrderMonth = 'Mar' Then 3
		When D.OrderMonth = 'Apr' Then 4
		When D.OrderMonth = 'May' Then 5
		When D.OrderMonth = 'Jun' Then 6
		When D.OrderMonth = 'Jul' Then 7
		When D.OrderMonth = 'Aug' Then 8
		When D.OrderMonth = 'Sep' Then 9
		When D.OrderMonth = 'Oct' Then 10
		When D.OrderMonth = 'Nov' Then 11
		When D.OrderMonth = 'Dec' Then 12
	End;

--what are different order status(Efficient)
Select
	DateName(Month, OrderDate) as OrderMonth,
	Sum(case when OrderStatus = 'Delivered' then 1 else 0 end) as Delivered,
	Sum(case when OrderStatus = 'Returned' then 1 else 0 end) as Returned,
	Sum(case when OrderStatus = 'Cancelled' then 1 else 0 end) as Cancelled
From 
	dbo.salesdata
group by datename(Month, OrderDate), Month(OrderDate)
order by Month(OrderDate)

--List top 5 states contributing to the sales
Select
	Top 5
	Orderstate,
	Sum(Amount) as Amount
From Dbo.SalesData
Group by OrderState
Order By Amount Desc

--Relation between age and gender based on numbers of orders
with AdultTable as(
	Select
		OrderMonth,
		count(Age_Group) as Adult
	From
		dbo.salesdata
	Where
		Age_Group = 'Adult'
	Group by
		OrderMonth		
),
TeenagerTable as(
	Select
		OrderMonth,
		count(Age_Group) as Teenager
	From
		dbo.salesdata
	Where
		Age_Group = 'Teenager'
	Group by
		OrderMonth		
),
SeniorTable as(
	Select
		OrderMonth,
		count(Age_Group) as Senior
	From
		dbo.salesdata
	Where
		Age_Group = 'Senior'
	Group by
		OrderMonth		
)

select
	A.OrderMonth,
	A.Adult as Adult,
	T.Teenager as Teenager,
	S.Senior as Senior
From AdultTable as A
Left join TeenagerTable as T 
	on
		A.OrderMonth = T.OrderMonth
Left join SeniorTable as S
	on
		A.OrderMonth = S.OrderMonth
order by
	Case
		When A.OrderMonth = 'Jan' Then 1
		When A.OrderMonth = 'Feb' Then 2
		When A.OrderMonth = 'Mar' Then 3
		When A.OrderMonth = 'Apr' Then 4
		When A.OrderMonth = 'May' Then 5
		When A.OrderMonth = 'Jun' Then 6
		When A.OrderMonth = 'Jul' Then 7
		When A.OrderMonth = 'Aug' Then 8
		When A.OrderMonth = 'Sep' Then 9
		When A.OrderMonth = 'Oct' Then 10
		When A.OrderMonth = 'Nov' Then 11
		When A.OrderMonth = 'Dec' Then 12
	End;

----Relation between age and gender based on numbers of orders(Efficient)
Select 
	Datename(Month, OrderDate) as OrderMonth,
	sum(case when Age_group = 'Adult' then 1 else 0 end) as Adult,
	sum(case when Age_Group ='Teenager' then 1 else 0 end) as Teenager,
	sum(case when Age_group = 'Senior' then 1 else 0 end) as Senior
From
	dbo.salesData
group by DATENAME(Month, OrderDate), Month(OrderDate)
order by Month(OrderDate);


--which channel is contributing to maximum sales
Select
	Channel,
	count(Order_id) as Orders
from
	dbo.SalesData
group by
	Channel

--Highest selling category
Select
	Category,
	Sum(Amount) as NetAmount
From
	Dbo.salesdata
Group by Category

Select Top 10 * from dbo.SalesData
