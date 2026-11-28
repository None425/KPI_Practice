# Online Retail II - SQL Business Analysis
**ChatGPT를 활용해 실무형 비즈니스 분석 과제를 받고, 직접 해결하며 SQL을 연습한 프로젝트입니다.**  
*Practicing SQL by solving real-world business analysis tasks created with the help of ChatGPT.*

## 프로젝트 소개
- 목적: SQL을 활용한 데이터 추출, 집계, KPI 계산 및 비즈니스 분석 역량 향상  
- 진행 방식: ChatGPT를 통해 분석 과제를 구성하고, MySQL로 직접 쿼리를 작성하여 결과를 확인하고 해석    
- 사용 도구: Chat GPT, MySQL Workbench 8.0, PowerBI, Tableau Public 
### 데이터셋: Online Retail II
- 출처: UCI Machine Learning Repository
- 링크: https://archive.ics.uci.edu/dataset/502/online+retail+ii
- 데이터 기간: 2009.12.01 ~ 2011.12.09
- 데이터 크기: 1,067,371건
- 라이선스: CC BY 4.0

### KPI 대시보드 
![Tableau Dashboard](./6.KPI_Dashboard/KPI_Tableau.png)

## 분석 목록  
## 1. 전체 매출 현황 파악  
[전체 매출 현황 분석](./1.Overall_Sales_Analysis/Overall_Sales_Analysis.md)
## 2. 매출 성장률 및 원인 분석  
[매출 성장 분석](./2.Sales_Growth_Analysis/Sales_Growth_Analysis.md)
## 3. 고객 재구매 및 유지 분석  
[고객 재구매 및 유지 분석](./3.Customer_Repurchase_Retention_Analysis/Customer_Repurchase_Retention_Analysis.md)  
## 4. 상품 및 국가별 매출 분석  
[상품 및 국가별 매출 분석](./4.Product_Country_Sales_Analysis/Product_Country_Sales_Analysis.md)
## 5. 취소 거래 및 데이터 품질 분석  
[취소 거래 및 데이터 품질 분석](./5.Cancellation_Data_Quality_Analysis/Cancellation_Data_Quality_Analysis.md)  
## 6. 경영진 보고용 KPI 리포트  
[KPI 대시보드 URL](https://public.tableau.com/app/profile/.66022123/viz/KPI_Practice_17957613807800/KPI?publish=yes)  
[KPI 대시보드.twbx](./6.KPI_Dashboard/KPI_Practice.twbx)

## 분석 결과 요약
### 1. 전체 매출 현황
**총매출: £20,813,918.41**  
**총주문 건수: 45,336건**  
**구매 고객 수: 5,881명**  
**평균 주문 금액(AOV): £459.10**  
### 2. 고객 재구매 분석
**재구매 고객 비율: 72.35%**  
**1회 구매 고객 비율: 27.65%**  
**반복 구매 고객 매출 비중: 96.8%**  
- 반복 구매 고객이 매출의 대부분을 차지한다는 점에서 기존 고객의 구매 유지와 재구매 유도가 매출 관리에 중요한 요소가 될 수 있다.     
EX) 구매 이력이 있는 고객을 대상으로 재구매 시점에 맞춘 상품 추천이나 맞춤형 프로모션을 제공하는 방안을 고려  
- 신규 고객 확보도 장기적인 고객 기반 확대를 위해 필요하다.     
EX) 신규 고객의 첫 구매 이후 추가 구매로 이어질 수 있도록 구매 경험을 개선하고 재구매를 유도하는 전략 방안 고려  
### 3. 상품 및 국가별 매출 분석
**국가별 매출 TOP5 : 영국(85.10%), 아일랜드(3.19%), 네덜란드(2.66%), 독일(2.07%), 프랑스(1.71%)**
**상위 5개 국가의 매출 비중 : 약 **94.73%****  
**상위 10개 상품의 전체 매출 비중 : 약 **7.85%****
- 매출이 특정 국가에 집중되어 있는 반면, 상품 매출은 여러 상품에 분산되어 있는 것을 확인했습니다.

### 4. 취소 거래 및 데이터 품질 분석  
**전체 주문 대비 취소율: 15.46%**  
**취소 거래 금액: £1,526,667.86**  
**취소 거래를 반영한 매출 감소 비율: 7.34%**  
**중복 데이터 제거 시 매출 차이: £496,334.12 (약 2.38%)**  

## 프로젝트 후기 및 배운 점
처음에는 SQL 연습을 목적으로 시작했는데, 막상 진행하다 보니 생각보다 신경 써야 할 부분이 많았다.   
데이터를 적재할 때부터 처음에는 Wizard를 이용해도 괜찮겠다 생각을 했었지만, 예상보다 시간이 너무 오래 걸려서 다른 방법을 찾아보고 다시 진행했다.  
또한 ChatGPT에게 1~6 단계별로 과제같이 달라고해서 그냥 아무생각없이 순서대로 진행을 하다보니깐 데이터 품질 확인자체를 뒤늦게 해버렸다.  
확인해보니 생각보다 많은 중복 데이터가 있었고, 이미 계산했던 매출에도 영향을 주는 것 같아서 난처했었다.  
또한 이 데이터는 취소, 반품 데이터가 잘 정제되어있는 느낌이 들었는데 정제가 안된 데이터였으면 어떻게 해야할지 막막했을 것 같다.  
