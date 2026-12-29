# 01. Students Performance Analysis

[Kaggle - Students Performance in Exams](https://www.kaggle.com/code/spscientist/student-performance-in-exams)를 다루며, 분석 결과는 일반화하지 않고 해석합니다.

### 가설 a. 시험 대비 과정(`test_prep`) 이수 여부에 따라 세 과목 평균 점수(`avg_score`)에 차이가 있다.
정규성, 등분산성 성립 여부에 따른 독립 표본 t 검정과 보완적 검정으로 Mann-Whitney U 검정을 이용합니다. [[보기]](https://github.com/renngg/01_students-performance-analysis/blob/main/notebooks/h-a_t-test.ipynb)


### 가설 b. 부모의 학력(`parental_education`)과 시험 대비 과정(`test_prep`)의 이수 여부는 서로 독립이 아니다.
두 범주형 자료의 전체 크기 및 기대도수가 충분히 큰지 확인 후, Chi-square 독립성 검정을 진행합니다. [[보기]](https://github.com/renngg/01_students-performance-analysis/blob/main/notebooks/h-b_chi2-test.ipynb)


### 가설 c. 출신(`origin`)에 따라 세 과목 평균 점수의 차이가 있다.
여러 집단에 대해 One-way ANOVA를 진행합니다. 또한, Kruskal-Wallis 검정으로 결론을 보강하며 사후 검정을 통해 결론을 구체화합니다. [[보기]](https://github.com/renngg/01_students-performance-analysis/blob/main/notebooks/h-c_one-way_anova.ipynb)


### 가설 d. 타 변수를 통제한 상태에서 출신(`origin`)은 평균 점수 변동을 추가로 설명한다.
평균 점수를 여러 범주형 요인에 회귀할 때, 설명력이 약한 것으로 의심되는 요인을 제외한 축소 모형을 구성하여 부분 F-검정을 수행합니다. [[보기]](https://github.com/renngg/01_students-performance-analysis/blob/main/notebooks/h-d_partial_f-test.ipynb)


### 가설 e. 타 변수를 통제한 상태에서 출신(`origin`)은 우수 학생(`is_high`) 여부에 대해 유의한 추가 설명력을 갖는다.
평균 점수가 75점 이상인 학생을 우수 학생(`is_high` = 1)으로 분류한 이항 반응변수를 여러 범주형 요인에 로지스틱 회귀할 때, 출신(`origin`) 요인을 제외한 축소 모형을 구성하여 가능도비 검정(LRT)를 수행합니다. [[보기]](https://github.com/renngg/01_students-performance-analysis/blob/main/notebooks/h-e_likelihood-ratio_test.ipynb)
