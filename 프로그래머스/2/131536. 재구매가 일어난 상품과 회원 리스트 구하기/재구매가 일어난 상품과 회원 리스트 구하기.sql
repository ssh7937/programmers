-- 코드를 입력하세요
SELECT USER_ID, PRODUCT_ID
FROM ONLINE_SALE 
GROUP BY USER_ID, PRODUCT_ID
HAVING COUNT(PRODUCT_ID) > 1
ORDER BY USER_ID ASC, PRODUCT_ID DESC;

# 그룹화(GROUP BY)된 결과에 조건을 걸 때는 반드시 HAVING 절을 사용
# 동일한 회원이 동일한 상품을 재구매한 경우를 찾아야 하므로, USER_ID와 PRODUCT_ID 두 컬럼을 모두 묶어주어야 함