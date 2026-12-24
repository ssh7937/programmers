-- 코드를 작성해주세요
SELECT 
    ID,
    CASE
        WHEN SIZE_OF_COLONY <= 100 THEN 'LOW'
        WHEN SIZE_OF_COLONY BETWEEN 101 AND 1000 THEN 'MEDIUM'
        WHEN SIZE_OF_COLONY > 1000 THEN 'HIGH' END AS SIZE
FROM ECOLI_DATA
ORDER BY ID;

/* CASE
    WHEN 조건1 THEN 결과1
    WHEN 조건2 THEN 결과2
    ELSE 기본결과         
END AS 새컬럼명       
ELSE 생략하면 WHEN 조건에 하나도 안 맞을 경우 NULL이 반환됨 */