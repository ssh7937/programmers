-- 코드를 입력하세요
SELECT ROUND(AVG(DAILY_FEE) , 0) AS AVERAGE_FEE
FROM CAR_RENTAL_COMPANY_CAR
WHERE CAR_TYPE IN ('SUV');

# 소수점 자리 표시
# round(컬럼명, 0) -> 소수점 표시 x (12345)
# round(컬럼명, 1) -> 소수점 첫째 자리까지 표시 (1234.5)