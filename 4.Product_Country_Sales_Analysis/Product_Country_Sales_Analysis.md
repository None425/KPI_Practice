# 4. 상품 및 국가별 매출 분석
## 4-1. 상품별 매출 분석
  - 상품별 판매 수량 계산
  - 상품별 누적 매출 계산
  - 매출 상위 상품 추출
  - 판매 수량 상위 상품 추출

### 분석 결과
| 상품코드 | 상품명 | 판매수량 | 누적매출 |
|---|---|---:|---:|
| 84077 | WORLD WAR 2 GLIDERS ASSTD DESIGNS | 110,249 | 25,259.90 |
| 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 96,688 | 266,923.55 |
| 84879 | ASSORTED COLOUR BIRD ORNAMENT | 81,817 | 132,187.92 |
| 23843 | PAPER CRAFT, LITTLE BIRDIE | 80,995 | 168,469.60 |
| 85099B | JUMBO BAG RED RETROSPOT | 79,285 | 150,935.56 |
| 23166 | MEDIUM CERAMIC TOP STORAGE JAR | 78,033 | 81,700.92 |
| 17003 | BROCADE RING PURSE | 71,440 | 14,959.19 |
| 21977 | PACK OF 60 PINK PAISLEY CAKE CASES | 56,794 | 28,490.98 |
| 84991 | 60 TEATIME FAIRY CAKE CASES | 54,716 | 27,404.22 |
| 22197 | SMALL POPCORN HOLDER | 49,984 | 44,090.13 |

### 분석 인사이트
- 판매수량이 가장 높은건 'WORLD WAR 2 GLIDERS ASSTD DESIGNS'로 약 11만개가 팔렸지만
누적 매출은 판매수량 순위 2번째인 'WHITE HANGING HEART T-LIGHT HOLDER'라는 제품으로 누적 매출이 약 26.7만 파운드로 판매수량 상위 10개 제품 중에 가장 높다.
- 판매 수량이 많다고 반드시 매출도 높은 것은 아니며, 상품별 판매 가격 차이가 매출 순위에 영향을 준다는 점을 확인할 수 있다.

### 참고 사항
- 취소된 거래, 상품명이 NULL이거나 공백인 데이터는 제외하였다.  
- 숫자로 시작하는 상품코드만 분석 대상으로 선정하였다.
- 판매 수량은 반품 및 음수 수량을 제외하였다.
- 누적 매출은 순매출 기준으로 했지만 판매 수량은 반품을 제외한 거래만을 계산하였다.

## 4-2. 국가별 매출 분석
  - 국가별 매출 계산
  - 국가별 주문 건수 계산
  - 국가별 구매 고객 수 계산
  - 매출 상위 국가 추출
### 분석 결과
| 국가 | 주문건수 | 구매고객수 | 매출 |
|---|---:|---:|---:|
| United Kingdom | 41,793 | 5,353 | 17,712,301.62 |
| EIRE | 626 | 5 | 664,431.78 |
| Netherlands | 229 | 22 | 554,232.34 |
| Germany | 789 | 107 | 431,262.46 |
| France | 622 | 95 | 356,944.60 |
| Australia | 95 | 15 | 169,968.11 |
| Spain | 154 | 41 | 109,178.53 |
| Switzerland | 93 | 22 | 101,011.29 |
| Sweden | 105 | 19 | 91,903.72 |
| Denmark | 43 | 12 | 69,862.19 |

### 분석 인사이트
- 영국의 매출은 약 1,771만 파운드로 전체 국가 중 압도적으로 높았고 그 다음은 EIRE(아일랜드)가 높은 매출을 기록하였다.
- 또한 영국 주문건수 및 구매고객수도 다른 상위10위 국가들에 비해 상당히 큰 차이를 보인다.
- 영국 기업을 기반으로 한 온라인 소매 데이터라서 영국 내 거래 비중이 높게 나타난 것으로 생각한다.

## 4-3. 상품 및 국가별 매출 비교
  - 국가별 주요 판매 상품 분석
  - 국가별 상품 매출 비중 분석
  - 주요 국가 및 상품의 매출 집중도 분석

### 분석 결과
*** 매출 상위 5개 국가별 주요 판매 상품 분석 ***
| 국가 | 순위 | 상품코드 | 상품명 | 판매수량 | 누적매출 |
|---|---:|---|---|---:|---:|
| United Kingdom | 1 | 84077 | WORLD WAR 2 GLIDERS ASSTD DESIGNS | 101,464 | 23,007.93 |
| United Kingdom | 2 | 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 89,012 | 246,724.15 |
| United Kingdom | 3 | 23843 | PAPER CRAFT, LITTLE BIRDIE | 80,995 | 168,469.60 |
| United Kingdom | 4 | 23166 | MEDIUM CERAMIC TOP STORAGE JAR | 77,036 | 80,575.63 |
| United Kingdom | 5 | 84879 | ASSORTED COLOUR BIRD ORNAMENT | 76,021 | 123,045.48 |
| Netherlands | 1 | 35961 | FOLKART ZINC HEART CHRISTMAS DEC | 6,697 | 4,868.77 |
| Netherlands | 2 | 22630 | DOLLY GIRL LUNCH BOX | 6,586 | 10,797.90 |
| Netherlands | 3 | 22629 | SPACEBOY LUNCH BOX | 6,460 | 10,696.20 |
| Netherlands | 4 | 21731 | RED TOADSTOOL LED NIGHT LIGHT | 6,154 | 8,973.30 |
| Netherlands | 5 | 22326 | ROUND SNACK BOXES SET OF 4 WOODLAND | 5,210 | 13,315.10 |
| Germany | 1 | 22326 | ROUND SNACK BOXES SET OF 4 WOODLAND | 2,758 | 7,867.30 |
| Germany | 2 | 20719 | WOODLAND CHARLOTTE BAG | 2,610 | 2,166.50 |
| Germany | 3 | 15036 | ASSORTED COLOURS SILK FAN | 2,100 | 1,486.92 |
| Germany | 4 | 21731 | RED TOADSTOOL LED NIGHT LIGHT | 1,808 | 2,983.20 |
| Germany | 5 | 84568 | GIRLS ALPHABET IRON ON PATCHES | 1,728 | 362.88 |
| France | 1 | 21088 | SET/6 FRUIT SALAD PAPER CUPS | 7,176 | 590.40 |
| France | 2 | 21096 | SET/6 FRUIT SALAD PAPER PLATES | 7,044 | 936.12 |
| France | 3 | 16047 | POP ART PEN CASE & PENS | 5,196 | 424.92 |
| France | 4 | 37340 | MULTICOLOUR SPRING FLOWER MUG | 4,992 | 499.20 |
| France | 5 | 85110 | BLACK SILVER FLOWER T-LIGHT HOLDER | 4,752 | 332.64 |
| EIRE | 1 | 84991 | 60 TEATIME FAIRY CAKE CASES | 5,580 | 2,601.00 |
| EIRE | 2 | 17084R | ASSORTED INCENSE PACK | 4,320 | 691.20 |
| EIRE | 3 | 21977 | PACK OF 60 PINK PAISLEY CAKE CASES | 4,212 | 1,973.40 |
| EIRE | 4 | 84992 | 72 SWEETHEART FAIRY CAKE CASES | 4,176 | 1,875.60 |
| EIRE | 5 | 21212 | PACK OF 72 RETRO SPOT CAKE CASES | 4,080 | 1,838.40 |

*** 매출 상위 5개 국가별 매출 비중 분석 ***
| 국가 | 순위 | 상품코드 | 상품명 | 판매수량 | 누적매출 | 매출비중(%) |
|---|---:|---|---|---:|---:|---:|
| United Kingdom | 1 | 22423 | REGENCY CAKESTAND 3 TIER | 22,918 | 291,249.35 | 1.69 |
| United Kingdom | 2 | 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 89,012 | 246,724.15 | 1.43 |
| United Kingdom | 3 | 23843 | PAPER CRAFT, LITTLE BIRDIE | 80,995 | 168,469.60 | 0.98 |
| United Kingdom | 4 | 47566 | PARTY BUNTING | 26,334 | 140,266.70 | 0.81 |
| United Kingdom | 5 | 85099B | JUMBO BAG RED RETROSPOT | 72,507 | 138,599.25 | 0.80 |
| Netherlands | 1 | 22326 | ROUND SNACK BOXES SET OF 4 WOODLAND | 5,210 | 13,315.10 | 2.42 |
| Netherlands | 2 | 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 4,270 | 10,932.50 | 1.99 |
| Netherlands | 3 | 22630 | DOLLY GIRL LUNCH BOX | 6,586 | 10,797.90 | 1.96 |
| Netherlands | 4 | 22629 | SPACEBOY LUNCH BOX | 6,460 | 10,696.20 | 1.94 |
| Netherlands | 5 | 23084 | RABBIT NIGHT LIGHT | 4,801 | 9,568.48 | 1.74 |
| Germany | 1 | 22423 | REGENCY CAKESTAND 3 TIER | 1,218 | 13,599.90 | 3.50 |
| Germany | 2 | 22326 | ROUND SNACK BOXES SET OF 4 WOODLAND | 2,758 | 7,867.30 | 2.02 |
| Germany | 3 | 22328 | ROUND SNACK BOXES SET OF 4 FRUITS | 1,609 | 4,573.75 | 1.18 |
| Germany | 4 | 21731 | RED TOADSTOOL LED NIGHT LIGHT | 1,808 | 2,983.20 | 0.77 |
| Germany | 5 | 22467 | GUMBALL COAT RACK | 1,120 | 2,591.40 | 0.67 |
| France | 1 | 23084 | RABBIT NIGHT LIGHT | 4,024 | 7,277.20 | 2.30 |
| France | 2 | 21731 | RED TOADSTOOL LED NIGHT LIGHT | 2,791 | 4,605.15 | 1.45 |
| France | 3 | 22326 | ROUND SNACK BOXES SET OF 4 WOODLAND | 1,267 | 3,660.85 | 1.16 |
| France | 4 | 22423 | REGENCY CAKESTAND 3 TIER | 294 | 3,518.10 | 1.11 |
| France | 5 | 84879 | ASSORTED COLOUR BIRD ORNAMENT | 2,132 | 3,295.88 | 1.04 |
| EIRE | 1 | 22423 | REGENCY CAKESTAND 3 TIER | 1,397 | 15,927.45 | 2.53 |
| EIRE | 2 | 20914 | SET/5 RED SPOTTY LID GLASS BOWLS | 2,202 | 5,670.30 | 0.90 |
| EIRE | 3 | 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 2,095 | 5,631.45 | 0.90 |
| EIRE | 4 | 21166 | COOK WITH WINE METAL SIGN | 3,098 | 5,542.64 | 0.88 |
| EIRE | 5 | 21181 | PLEASE ONE PERSON METAL SIGN | 2,364 | 4,460.40 | 0.71 |

*** 매출 비중 상위 10개 국가 ***
| 국가 | 매출 | 매출순위 | 전체 매출비중(%) |
|---|---:|---:|---:|
| United Kingdom | 17,712,301.62 | 1 | 85.10 |
| EIRE | 664,431.78 | 2 | 3.19 |
| Netherlands | 554,232.34 | 3 | 2.66 |
| Germany | 431,262.46 | 4 | 2.07 |
| France | 356,944.60 | 5 | 1.71 |
| Australia | 169,968.11 | 6 | 0.82 |
| Spain | 109,178.53 | 7 | 0.52 |
| Switzerland | 101,011.29 | 8 | 0.49 |
| Sweden | 91,903.72 | 9 | 0.44 |
| Denmark | 69,862.19 | 10 | 0.34 |

*** 매출 비중 상위 10개 상품 ***
| 상품코드 | 상품명 | 누적매출 | 매출순위 | 전체 매출비중(%) |
|---|---|---:|---:|---:|
| 22423 | REGENCY CAKESTAND 3 TIER | 344,563.25 | 1 | 1.71 |
| 85123A | WHITE HANGING HEART T-LIGHT HOLDER | 266,923.55 | 2 | 1.33 |
| 23843 | PAPER CRAFT, LITTLE BIRDIE | 168,469.60 | 3 | 0.84 |
| 85099B | JUMBO BAG RED RETROSPOT | 150,935.56 | 4 | 0.75 |
| 47566 | PARTY BUNTING | 149,187.05 | 5 | 0.74 |
| 84879 | ASSORTED COLOUR BIRD ORNAMENT | 132,187.92 | 6 | 0.66 |
| 22086 | PAPER CHAIN KIT 50'S CHRISTMAS | 123,141.54 | 7 | 0.61 |
| 79321 | CHILLI LIGHTS | 85,489.91 | 8 | 0.43 |
| 23166 | MEDIUM CERAMIC TOP STORAGE JAR | 81,700.92 | 9 | 0.41 |
| 84347 | ROTATING SILVER ANGELS T-LIGHT HLDR | 74,448.92 | 10 | 0.37 |

### 분석 종합 인사이트
- 국가별 매출은 영국에 크게 집중되어 있으며, 상위 5개 국가가 전체 매출의 94.73%를 차지했다.  
- 국가별 판매수량과 매출 상위 상품에는 차이가 있었다. 판매수량이 많은 상품이 반드시 매출 상위 상품인 것은 아니기 때문에 판매량과 매출을 함께 고려할 필요가 있다.  
- `REGENCY CAKESTAND 3 TIER`와 `WHITE HANGING HEART T-LIGHT HOLDER` 등 일부 상품은 여러 국가에서 높은 매출을 기록했다. 반면 국가별로 매출 1위 상품에는 차이가 있었다.  