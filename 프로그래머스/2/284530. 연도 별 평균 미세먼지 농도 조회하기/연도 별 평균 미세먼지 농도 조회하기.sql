-- 코드를 작성해주세요
SELECT YEAR(YM) AS YEAR, ROUND(AVG(PM_VAL1), 2) AS 'PM10', ROUND(AVG(PM_VAL2), 2) AS 'PM2.5'
FROM AIR_POLLUTION
WHERE LOCATION2 = '수원'
GROUP BY YEAR(YM)
ORDER BY YEAR(YM);

# 별칭 설정 시 영문, 숫자, _만 허용됨
# .과 같은 특수 문자가 들어갈 경우 작음 따옴표로 묶어줘야함