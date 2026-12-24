-- 코드를 작성해주세요
SELECT DISTINCT A.ID, A.EMAIL, A.FIRST_NAME, A.LAST_NAME
FROM DEVELOPERS A INNER JOIN SKILLCODES B ON A.SKILL_CODE & B.CODE = B.CODE
WHERE B.NAME IN ('Python', 'C#')
ORDER BY A.ID;

# 비트 연산자 &
# 두 숫자를 이진수(0과 1)로 변환한 뒤 같은 자릿수끼리 비교하여 둘 다 1일 때만 1을 반환
# 이를 통해 여러 스킬이 합쳐진 숫자(D.SKILL_CODE)에서 특정 스킬(S.CODE)이 포함되어 있는지 판별 가능 (연산 앞 뒤 바뀌어도 결과 동일)

# ON A.SKILL_CODE & B.CODE = B.CODE
# & 연산의 결과는 숫자이므로 ON 절에 넣을 수 있는 True/False 조건식으로 만들어야 함
# MySQL에서는 = B.CODE 없이 실행하게 되도 큰 문제가 없음 (숫자만 써도 0이 아니면 자동으로 참(True)으로 처리해주기 때문) 그러나 다른 DB(Oracle, PostgreSQL 등)에서는 에러가 발생