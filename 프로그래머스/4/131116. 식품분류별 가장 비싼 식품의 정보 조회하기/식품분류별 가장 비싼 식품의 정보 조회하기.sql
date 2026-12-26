-- 코드를 입력하세요
SELECT CATEGORY, PRICE, PRODUCT_NAME
FROM FOOD_PRODUCT
WHERE (CATEGORY, PRICE) IN (SELECT CATEGORY, MAX(PRICE) 
                            FROM FOOD_PRODUCT 
                            GROUP BY CATEGORY 
                            HAVING CATEGORY IN ('과자', '국', '김치', '식용유'))
ORDER BY PRICE DESC;

# 서브 쿼리 처리 시 PRICE만 기준으로 잡으면 특정 카테고리의 최고가와 금액이 우연히 똑같은 다른 카테고리의 상품까지 함께 조회되기 때문에, 반드시 (CATEGORY, PRICE) 세트로 묶어 어느 그룹의 최댓값인지 꼬리표를 붙여야 한다