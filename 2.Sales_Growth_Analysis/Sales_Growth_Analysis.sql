USE uk;
# 2-1 월별 매출 성장률 분석
# 전월 매출 조회
With Month_Sales AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as total_sales
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
)
Select sales_year '년', sales_month '월', total_sales as '당월 매출',
	lag(total_sales) over (order by sales_year, sales_month) as '전월 매출'
		FROM month_sales
			order by 1,2;
# 전월 대비 매출 증감액,성장률 계산
With Month_Sales AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as curr_sales
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
), 
Previous_Sales AS(
Select sales_year, sales_month, curr_sales,
	lag(curr_sales) over (order by sales_year, sales_month) as prev_sales
		FROM Month_Sales
)
SELECT sales_year '년', sales_month '월', curr_sales '당월 매출', prev_sales '전월 매출',
	CASE WHEN prev_sales != 0 then ROUND((curr_sales - prev_sales),2) END  as '매출 증감액',
	ROUND((curr_sales - prev_sales) / nullif(prev_sales,0) *100,2) as '매출 성장률'
		FROM Previous_Sales 
			ORDER BY 1,2;

#매출이 가장 크게 증가한 달과 감소한 달을 파악하라.
With Month_Sales AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as curr_sales
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
), 
Previous_Sales AS(
Select sales_year, sales_month, curr_sales,
	lag(curr_sales) over (order by sales_year, sales_month) as prev_sales,
	curr_sales - lag(curr_sales) over (order by sales_year, sales_month) as mom_revenue
		FROM Month_Sales
)
SELECT sales_year '년', sales_month '월', curr_sales '당월 매출', prev_sales '전월 매출',
	ROUND((curr_sales - prev_sales),2) as '매출 증감액',
	ROUND((curr_sales - prev_sales) / nullif(prev_sales,0) *100,2) as '매출 성장률'
		FROM Previous_Sales 
			ORDER BY 5 DESC;
-------------------------------------------------------------------------------------
#1. 월별 총 주문 건수를 계산하라.
SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month,
		COUNT(Distinct Invoice) as  total_order 
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2
					ORDER BY 1,2;
#2.월별 평균 주문 금액(AOV)을 계산하라.
SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month,
		SUM(Quantity*Price)/COUNT(Distinct Invoice) as AOV
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2
					ORDER BY 1,2;
#3. 전월 대비 주문 건수 성장률
WITH Month_Order AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month,
		COUNT(Distinct Invoice) as  total_order
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2
),
Previous_Order AS(
	SELECT sales_year , sales_month, total_order,
        LAG(total_order) over (order by sales_year, sales_month) as prev_order
			FROM Month_Order
)
SELECT sales_year '년', sales_month '월', total_order '당월 주문 건수', prev_order '전월 주문 건수',
	CONCAT(ROUND((total_order - prev_order) / nullif(prev_order,0)*100,2),'%') as '전월 대비 주문 건수 성장률'
		FROM Previous_Order
			ORDER BY 1,2;
#4. 전월 대비 AOV 성장률을 계산하라.
WITH MONTH_AOV AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month,
		SUM(Quantity*Price)/COUNT(Distinct Invoice) as curr_aov
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2
),
	Previous_AOV AS(
	SELECT sales_year, sales_month, curr_aov,
		LAG(curr_aov) OVER (ORDER BY sales_year, sales_month) AS prev_aov
			FROM MONTH_AOV
)
SELECT sales_year '년', sales_month'월', curr_aov '당월 AOV', prev_aov '전월 AOV',
	ROUND((curr_aov - prev_aov) / nullif(prev_aov,0) *100,2) AS '전월 대비 AOV 성장률'
		FROM Previous_AOV
			ORDER BY 1,2 ;
------------------------------------------------------------
/*
- 매출이 증가한 원인은 주문 건수 증가인가?
- 주문 건수는 줄었지만 AOV가 증가한 달이 있는가?
- 매출 변동에 더 큰 영향을 준 지표는 무엇인가?
*/
#1. 매출 성장률과 주문 수 성장률을 비교하라.
With Month_Result AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as curr_sales , 
        COUNT(Distinct Invoice) as  curr_orders
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
), 
Previous_Result AS(
Select sales_year, sales_month, curr_sales, curr_orders,
	lag(curr_sales) over (order by sales_year, sales_month) as prev_sales,
    lag(curr_orders) over (order by sales_year, sales_month) as prev_orders
		FROM Month_Result
)
SELECT sales_year '년', sales_month '월',
	CONCAT(ROUND((curr_sales - prev_sales) / nullif(prev_sales,0) *100,2),'%') as '매출 성장률',
    CONCAT(ROUND((curr_orders - prev_orders) / nullif(prev_orders,0) *100,2),'%') as '주문 성장률'
		FROM Previous_Result 
			ORDER BY 1,2;
#2. 매출 성장률과 AOV 성장률을 비교하라.
With Month_Result AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as curr_sales , 
        SUM(Quantity*Price)/COUNT(Distinct Invoice) as curr_AOV
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
), 
Previous_Result AS(
Select sales_year, sales_month, curr_sales, curr_AOV,
	lag(curr_sales) over (order by sales_year, sales_month) as prev_sales,
    lag(curr_AOV) over (order by sales_year, sales_month) as prev_AOV
		FROM Month_Result
)
SELECT sales_year '년', sales_month '월',
	CONCAT(ROUND((curr_sales - prev_sales) / nullif(prev_sales,0) *100,2),'%') as '매출 성장률',
    CONCAT(ROUND((curr_AOV - prev_AOV) / nullif(prev_AOV,0) *100,2),'%') as 'AOV 성장률'
		FROM Previous_Result 
			ORDER BY 1,2;
#3. 매출 증가 및 감소가 발생한 달의 특징을 정리하라.
With Month_Result AS(
	SELECT YEAR(InvoiceDate)AS sales_year , MONTH(InvoiceDate) AS sales_month, 
		sum(Quantity*Price) as curr_sales , 
        COUNT(Distinct Invoice) as  curr_orders ,
        SUM(Quantity*Price)/COUNT(Distinct Invoice) as curr_AOV
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
), 
Previous_Result AS(
Select sales_year, sales_month, curr_sales, curr_orders, curr_AOV,
	lag(curr_sales) over (order by sales_year, sales_month) as prev_sales,
    lag(curr_orders) over (order by sales_year, sales_month) as prev_orders,
    lag(curr_AOV) over (order by sales_year, sales_month) as prev_AOV
		FROM Month_Result
)
SELECT sales_year '년', sales_month '월',
	ROUND((curr_sales - prev_sales) / nullif(prev_sales,0) *100,2) as '매출 성장률',
    ROUND((curr_orders - prev_orders) / nullif(prev_orders,0) *100,2) as '주문 성장률',
    ROUND((curr_AOV - prev_AOV) / nullif(prev_AOV,0) *100,2) as 'AOV 성장률'
		FROM Previous_Result 
			ORDER BY 1,2;