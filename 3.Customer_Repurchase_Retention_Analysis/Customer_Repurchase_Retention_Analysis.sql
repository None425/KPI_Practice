#3-1. 고객별 구매 분석
#1. 고객별 총 주문 횟수를 계산하라.
SELECT Customer_ID '고객 번호', COUNT(Distinct INVOICE) as '주문량'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1 
			ORDER BY 2 DESC;
#2. 고객별 누적 구매 금액을 계산하라.
SELECT Customer_ID '고객 번호', ROUND(SUM(Quantity*Price),2) as '누적 구매 금액'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1 
			ORDER BY 2 DESC;
#3. 고객별 평균 주문 금액을 계산하라.
SELECT Customer_ID '고객 번호', ROUND(SUM(Quantity*Price) / COUNT(DISTINCT INVOICE),2) as '평균 주문 금액'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1 
			ORDER BY 2 DESC;
#3- 1 - 1~3 총합
SELECT Customer_ID '고객 번호', 
	COUNT(Distinct INVOICE) as '주문량',
	ROUND(SUM(Quantity*Price),2) as '누적 구매 금액',
    ROUND(SUM(Quantity*Price) / COUNT(DISTINCT INVOICE),2) as '평균 주문 금액'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1 
			ORDER BY 2 DESC;
#4. 구매 금액 기준 상위 10명의 고객을 추출하라.
SELECT DENSE_RANK() OVER (ORDER BY SUM(Quantity*Price) DESC) AS '주문 금액 순위',
	Customer_ID '고객 번호', ROUND(SUM(Quantity*Price),2) as '주문 금액'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 2
			ORDER BY 1
				LIMIT 10;
------------------------------------------------------------------------------
#3-2. 재구매율 분석
#1. 전체 구매 고객 수를 계산하라.
SELECT COUNT(DISTINCT Customer_ID) as '전체 구매 고객 수'
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0;
#2. 2회 이상 구매한 고객 수를 계산하라.
WITH Customer_list AS(
SELECT Customer_ID, COUNT(Distinct INVOICE) as total_order 
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1
)
SELECT COUNT(*) as '2회이상 구매 고객'
	FROM Customer_list WHERE total_order >= 2;
#3. 재구매 고객 비율을 계산하라.
WITH Customer_list AS(
SELECT Customer_ID, COUNT(Distinct INVOICE) as total_order 
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1
)
SELECT ROUND((SELECT COUNT(*) FROM Customer_list WHERE total_order >= 2) / COUNT(*)*100,2) as '재구매 고객 비율(%)' 
	FROM Customer_list ; #재구매 고객 비율 : 72.35%
/* (SELECT COUNT(*) FROM Customer_list WHERE total_order >= 2) 서브쿼리 대신 SUM(CASE WHEN total_order >= 2 THEN 1 ELSE 0 END) 사용 가능 */
#4. 구매 횟수별 고객 분포를 파악하라.
WITH Customer_list AS(
SELECT Customer_ID, COUNT(Distinct INVOICE) as total_order 
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1
)
SELECT total_order '구매 횟수', COUNT(*) as '고객 수'
	FROM Customer_list
		GROUP BY 1
			ORDER BY 1;
# - 반복 구매 고객이 매출에서 차지하는 비중은 얼마인가?
WITH Customer_list AS(
SELECT Customer_ID, COUNT(Distinct INVOICE) as total_order,
	SUM(Quantity*Price) as total_sales
	FROM online_retail	WHERE INVOICE NOT LIKE 'C%' AND Customer_ID <> 0
		GROUP BY 1
),
Customer_type AS(
SELECT Customer_ID, total_order, total_sales,
		CASE WHEN total_order = 1 then '1회 구매 고객'
			WHEN total_order > 1 then '반복 구매 고객'
				End AS customer_type
					FROM Customer_list
)
SELECT customer_type AS '고객 유형', COUNT(*) '고객 수', ROUND(SUM(total_sales),2) '누적 구매 금액',
	ROUND( SUM(total_sales) / (SELECT sum(total_sales) from Customer_list) * 100,2) '매출 비중(%)'
		FROM Customer_type
			GROUP BY 1
				ORDER BY 1;