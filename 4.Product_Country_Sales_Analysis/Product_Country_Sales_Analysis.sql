use uk;
## 4. 상품 및 국가별 매출 분석
### 4-1. 상품별 매출 분석
# - 상품별 판매 수량 계산
	Select StockCode AS '상품코드',Description as '상품명', SUM(Quantity) as '판매량'
		FROM online_retail  WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND Quantity > 0 AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
				GROUP BY 1,2;
# - 상품별 누적 매출 계산	
	Select StockCode AS '상품코드',Description as '상품명', SUM(Quantity*Price) as '누적매출'
		FROM online_retail WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
			GROUP BY 1,2;
#- 매출 상위 상품 추출
	Select StockCode AS '상품코드',Description as '상품명', SUM(Quantity*Price) as '누적매출'
		FROM online_retail WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
			GROUP BY 1, 2
				ORDER BY 3 DESC
					Limit 10;
#- 판매 수량 상위 상품 추출
SELECT StockCode AS '상품코드', Description AS '상품명', 
	SUM(CASE WHEN Quantity > 0 THEN Quantity ELSE 0 END) AS '판매수량', ROUND(SUM(Quantity * Price), 2) AS '누적매출'
		FROM online_retail WHERE Invoice NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
			GROUP BY 상품코드, 상품명
				ORDER BY 판매수량 DESC, 누적매출 DESC
					LIMIT 10;
#누적 매출은 순매출 기준으로 했지만 판매 수량은 반품을 제외한 거래만을 계산.
### 4-2. 국가별 매출 분석
# - 국가별 매출 계산
SELECT Country as '국가' , ROUND(SUM(Quantity * Price),2) as '매출'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%' 
		GROUP BY 1
			ORDER BY 2 DESC;
# - 국가별 주문 건수 계산
SELECT Country as '국가' , COUNT(DISTINCT Invoice) as '주문건수'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%'
		GROUP BY 1
			ORDER BY 2 DESC;
# - 국가별 구매 고객 수 계산
SELECT Country as '국가' , 
	COUNT(DISTINCT CASE WHEN Customer_ID <> 0 THEN Customer_ID END) AS '구매고객수'
		FROM online_retail WHERE INVOICE NOT LIKE 'C%'
			GROUP BY 1
				ORDER BY 2 DESC;
# - 매출 상위 국가 추출
SELECT Country as '국가' , ROUND(SUM(Quantity * Price),2) as '매출'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%'
		GROUP BY 1
			ORDER BY 2 DESC
				LIMIT 10;
#4 - 2 - 1~3합
SELECT Country as '국가' , COUNT(DISTINCT Invoice) as '주문건수', 
COUNT(DISTINCT CASE WHEN Customer_ID IS NOT NULL AND Customer_ID <> 0 THEN Customer_ID END) AS '구매고객수',
ROUND(SUM(Quantity * Price),2) as '매출'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%' 
		GROUP BY 국가
			ORDER BY 매출 DESC
				LIMIT 10;
### 4-3. 상품 및 국가별 매출 비교
# - 국가별 주요 판매 상품 분석
WITH TOP_COUNTRY AS(
SELECT Country 
	FROM online_retail	WHERE Invoice NOT LIKE 'C%'
		GROUP BY Country
			ORDER BY SUM(Quantity * Price) DESC
				LIMIT 5
),
COUNTRY_PRODUCTS AS(
SELECT Country as '국가', RANK() OVER (partition by country order by SUM(CASE WHEN Quantity > 0 THEN Quantity ELSE 0 END) DESC) as '순위',
 StockCode as '상품코드',Description as '판매상품명', SUM(CASE WHEN Quantity > 0 THEN Quantity ELSE 0 END) '판매수량',
 ROUND(SUM(Quantity * Price),2) as '누적매출'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
    AND COUNTRY IN (SELECT COUNTRY FROM TOP_COUNTRY)
		GROUP BY 1,3,4
)
SELECT * FROM COUNTRY_PRODUCTS WHERE 순위 <= 5
	ORDER BY 국가 DESC, 순위 ;
# - 국가별 상품 매출 비중 분석
WITH TOP_COUNTRY AS(
SELECT Country 
	FROM online_retail	WHERE Invoice NOT LIKE 'C%'
		GROUP BY Country
			ORDER BY SUM(Quantity * Price) DESC
				LIMIT 5
),
COUNTRY AS(
	SELECT Country, SUM(Quantity*Price) as total_sell 
		FROM online_retail WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
			Group BY Country
),
COUNTRY_PRODUCTS AS(
SELECT Country, StockCode, Description, 
SUM(CASE WHEN Quantity > 0 THEN Quantity ELSE 0 END) '판매수량',
 ROUND(SUM(Quantity * Price),2) as '누적매출'
	FROM online_retail WHERE INVOICE NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
		AND COUNTRY IN (SELECT Country FROM TOP_COUNTRY)
		GROUP BY Country, StockCode, Description
), 
RANK_COUNTRY AS(
SELECT CP.Country AS '국가',
	ROW_NUMBER() OVER (PARTITION BY CP.Country ORDER BY CP.누적매출 DESC, CP.판매수량 DESC, CP.StockCode) AS 순위,
    CP.StockCode as '상품코드', CP.Description as '상품명', CP.판매수량,
	ROUND(CP.누적매출,2) as '누적매출', ROUND(CP.누적매출/C.total_sell*100,2) as '매출비중'
		FROM COUNTRY_PRODUCTS CP JOIN COUNTRY C
			ON CP.Country = C.Country
)
SELECT * FROM RANK_COUNTRY WHERE 순위 <= 5
	ORDER BY 국가 desc, 순위;
# - 주요 국가 및 상품의 매출 집중도 분석
WITH COUNTRY AS (
SELECT Country, SUM(Quantity * Price) AS 국가매출
    FROM online_retail WHERE Invoice NOT LIKE 'C%'
		GROUP BY Country
),
RANKED_COUNTRY AS (
SELECT Country AS 국가, ROUND(국가매출, 2) AS 매출,
        RANK() OVER (ORDER BY 국가매출 DESC) AS 순위,
        ROUND(국가매출 / SUM(국가매출) OVER () * 100, 2) AS 전체매출비중(%)
    FROM COUNTRY
)
SELECT * FROM RANKED_COUNTRY
	ORDER BY 순위
		Limit 10;
# 상품 매출 집중도
WITH PRODUCTS AS (
SELECT StockCode, Description, SUM(Quantity * Price) AS 상품매출
    FROM online_retail WHERE Invoice NOT LIKE 'C%' AND Description IS NOT NULL AND TRIM(Description) <> '' AND StockCode REGEXP '^[0-9]'
		GROUP BY StockCode, Description
),
RANKED_PRODUCTS AS (
SELECT StockCode AS 상품코드, Description AS 상품명, ROUND(상품매출, 2) AS 매출,
        RANK() OVER (ORDER BY 상품매출 DESC) AS 순위, 
        ROUND(상품매출 / SUM(상품매출) OVER () * 100, 2) AS 매출비중
			FROM PRODUCTS
)
SELECT * FROM RANKED_PRODUCTS
	ORDER BY 순위
     Limit 10;