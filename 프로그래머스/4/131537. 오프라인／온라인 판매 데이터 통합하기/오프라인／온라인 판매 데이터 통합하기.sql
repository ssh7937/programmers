-- 코드를 입력하세요
SELECT SALES_DATE, PRODUCT_ID, USER_ID, SALES_AMOUNT
FROM ONLINE_SALE
WHERE YEAR(SALES_DATE) = 2022 AND MONTH(SALES_DATE) = 03

UNION ALL

SELECT SALES_DATE, PRODUCT_ID, NULL, SALES_AMOUNT
FROM OFFLINE_SALE
WHERE YEAR(SALES_DATE) = 2022 AND MONTH(SALES_DATE) = 03
ORDER BY SALES_DATE, PRODUCT_ID, USER_ID;

# 오프라인에서는 USER_ID가 모두 NULL 값이기 때문에 같은 날(SALES_DATE), 같은 상품(PRODUCT_ID), 같은 수량(SALES_AMOUNT)이 다른 손님에 의해 여러 번 팔렸어도 테이블에 각각의 판매 기록이 동일하게 출력됨, 이로 인해 UNION을 쓸 경우 서로 다른 두 건의 판매 기록이 중복으로 간주되어 1건으로 합쳐져 버림 -> 따라서 이를 방지하기 위해 UNION ALL 사용이 필요
# 한쪽 테이블에는 아예 존재하지 않는 컬럼을 다른 쪽 테이블과 합칠 때 그 빈자리를 채우기 위해 NULL을 사용
# ORDER BY는 두 SELECT 결과가 UNION ALL로 모두 합쳐진 최종 결과 전체를 대상으로 가장 마지막에 한 번만 적용