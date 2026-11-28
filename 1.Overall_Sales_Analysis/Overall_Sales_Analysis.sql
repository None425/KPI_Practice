USE uk;
# 1-1. 전체 거래 데이터의 매출 규모
/* 전체 매출 계산
전체 주문 건수 계산
실제 구매 고객 수 계산
평균 주문 금액(AOV) 계산
*/
WITH Sales_Data AS(
	SELECT * FROM online_retail
		WHERE Invoice NOT LIKE 'C%' 
        )
SELECT CONCAT('£', FORMAT(sum(Quantity*Price),2)) as '총매출', 
		FORMAT(COUNT(DISTINCT Invoice),0) AS '총주문건수',
		COUNT(DISTINCT CASE WHEN Customer_ID IS NOT NULL AND Customer_ID <> 0 THEN Customer_ID END) AS '구매고객수',
		CONCAT('£', FORMAT(SUM(Quantity*Price)/COUNT(DISTINCT Invoice),2)) AS '평균주문금액(AOV)' FROM Sales_Data;
# 1-2. 월별 매출 현황 분석
/*
연도별·월별 매출 계산
월별 주문 건수 계산
월별 구매 고객 수 계산
월별 AOV 계산
*/   
SELECT YEAR(InvoiceDate)AS '년' , MONTH(InvoiceDate) AS '월', 
		ROUND(SUM(Quantity*Price),2) as '총매출',
        COUNT(DISTINCT Invoice) AS '총주문건수',
		COUNT(DISTINCT CASE WHEN Customer_ID IS NOT NULL AND Customer_ID <> 0 THEN Customer_ID END) AS '구매고객수',
		ROUND(SUM(Quantity*Price)/COUNT(DISTINCT Invoice),2) AS '평균주문금액(AOV)'
			FROM online_retail WHERE Invoice NOT LIKE'C%'
				GROUP BY 1,2 
					ORDER BY 1,2;
