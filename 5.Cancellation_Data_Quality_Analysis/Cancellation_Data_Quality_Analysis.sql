use uk;
# 5. 취소 거래 및 데이터 품질 분석
## 5-1. 취소 거래 분석
# - 취소 주문 건수 계산
SELECT COUNT(Distinct Invoice) as '취소주문량'
	FROM online_retail WHERE Invoice like 'C%';
# - 전체 주문 대비 취소율 계산
SELECT ROUND((SELECT COUNT(Distinct Invoice) FROM online_retail WHERE Invoice like 'C%') / COUNT(Distinct Invoice)*100,2) as '주문대비취소율'
	FROM online_retail ; 
# - 월별 취소 주문 추이 분석
SELECT Year(InvoiceDate) '년', Month(InvoiceDate) '월', COUNT(Distinct Invoice) as '취소주문건수'
	FROM online_retail WHERE Invoice like 'C%'
		GROUP BY 년,월
			ORDER BY 년,월;
# 취소 거래 금액 분석
SELECT Year(InvoiceDate) '년', Month(InvoiceDate) '월', COUNT(Distinct Invoice) as '취소주문건수',
	ROUND(ABS(SUM(Quantity*Price)),2) as '취소금액'
	FROM online_retail WHERE Invoice like 'C%'
		GROUP BY 년,월
			ORDER BY 년,월;
            
SELECT ROUND(ABS(SUM(Quantity*Price)),2) as '취소금액'
	FROM online_retail WHERE Invoice like 'C%';
## 5-2. 데이터 품질 분석
#고객 ID 누락 데이터 확인
SELECT count(*) as '고객ID누락데이터' FROM online_retail WHERE Customer_ID IS NULL OR Customer_ID <= 0;
#음수 수량 데이터 확인
SELECT count(Quantity) as '음수수량데이터' FROM online_retail WHERE Quantity < 0;
#비정상 가격 데이터 확인
SELECT count(*) as '비정상 가격', (SELECT count(Price) FROM online_retail WHERE Price=0) '가격0원' FROM online_retail WHERE Price is null or Price < 0;
# 가격0원인 것은 무료 증정품, 프로모션, 샘플 상품과 같은 정상적인 거래 가능성이 있다고 생각한다.
#중복 데이터 확인
SELECT
    COUNT(*) AS '동일한중복그룹',
    SUM(중복건수) AS '그룹에포함된전체행',
    SUM(중복건수 - 1) AS '중복추가행수'
FROM ( SELECT COUNT(*) AS '중복건수'
    FROM online_retail
		GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
			HAVING COUNT(*) > 1
) AS A;
#데이터 품질 문제와 매출 분석의 영향 파악
With duplicate_data as(SELECT *, 
ROW_NUMBER () OVER (partition by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country) AS rn
    FROM online_retail
)
SELECT ROUND(SUM(Quantity*Price),2) as '중복포함매출',
	ROUND(SUM(CASE WHEN rn = 1 THEN Quantity*Price ELSE 0 END),2) as '중복제외매출',
    ROUND(SUM(CASE WHEN rn > 1 THEN Quantity*Price ELSE 0 END),2) as '중복데이터매출영향',
    ROUND(SUM(CASE WHEN rn > 1 THEN Quantity*Price ELSE 0 END)/NULLIF(SUM(Quantity*Price),0)*100,2) as '중복데이터매출영향비중' 
		FROM duplicate_data
			WHERE Invoice NOT LIKE 'C%';
## 5-3. 취소 거래 전후 매출 비교
# 취소 거래 포함 매출 계산
# 취소 거래 제외 매출 계산
SELECT ABS((SELECT SUM(Quantity) FROM online_retail WHERE Invoice like 'C%')) as '취소수량합계',
	(SELECT Sum(Quantity*Price) FROM online_retail) as '취소포함매출',
	Sum(Quantity*Price)  as '취소제외매출' 
		FROM online_retail WHERE Invoice not like 'C%'; 
# 두 결과의 차이 비교
SELECT ABS(SUM(CASE WHEN Invoice LIKE 'C%' THEN Quantity * Price ELSE 0 END)) AS '취소거래금액',
    SUM(CASE WHEN Invoice NOT LIKE 'C%' THEN Quantity * Price ELSE 0 END) AS '취소제외매출',
    SUM(Quantity * Price) AS '취소포함매출',
    ROUND( ABS(SUM(CASE WHEN Invoice LIKE 'C%' THEN Quantity * Price ELSE 0 END))/SUM(CASE WHEN Invoice NOT LIKE 'C%' THEN Quantity * Price ELSE 0 END)*100,2) AS '취소거래매출감소비율'
		FROM online_retail;
# 실제 매출 지표에 미치는 영향 해석