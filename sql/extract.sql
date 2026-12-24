SELECT
    gender,
    "race/ethnicity" AS origin,
    "parental level of education" AS parental_education,
    lunch,
    "test preparation course" AS test_prep,
    "math score" AS math_score,
    "reading score" AS reading_score,
    "writing score" AS writing_score,
    ROUND(("math_score" + "reading_score" + "writing_score") / 3.0, 2) AS avg_score,
FROM "../data/raw/StudentsPerformance.csv";

-- 쿼리 작성만 해두고 분석 ipynb에서 duckdb로 읽어 실행