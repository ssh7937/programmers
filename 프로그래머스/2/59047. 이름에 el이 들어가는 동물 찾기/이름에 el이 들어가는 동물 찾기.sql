-- 코드를 입력하세요
SELECT ANIMAL_ID, NAME
FROM ANIMAL_INS
WHERE ANIMAL_TYPE = 'DOG' AND LOWER(NAME) LIKE '%el%'
ORDER BY NAME, ANIMAL_ID;

# LOWER(컬럼명) : 해당 컬럼의 값을 모두 소문자로 변환
# UPPER(컬럼명) : 해당 컬럼의 값을 모두 대문자로 변환