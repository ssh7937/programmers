-- 코드를 작성해주세요
SELECT YEAR(DIFFERENTIATION_DATE) AS YEAR, MAX(SIZE_OF_COLONY) OVER (PARTITION BY YEAR(DIFFERENTIATION_DATE)) - SIZE_OF_COLONY AS YEAR_DEV, ID
FROM ECOLI_DATA
ORDER BY YEAR(DIFFERENTIATION_DATE), YEAR_DEV;

# 함수() OVER (PARTITION BY 기준컬럼 ORDER BY 정렬기준_컬럼)
# PARTITION BY는 기존 행을 합치거나 줄이지 않으면서 특정 기준별로 집계나 순위를 계산할 때 사용하는 윈도우 함수
# PARTITION BY는 단독으로 쓰이지 않고 항상 OVER() 절 안에 작성
# 함수() : SUM(), AVG(), COUNT(), RANK(), ROW_NUMBER(), LAG(), LEAD() 등
# PARTITION BY 기준컬럼 : 데이터를 어떤 그룹으로 나눌지 지정 (생략 시 전체 데이터를 하나로 계산)