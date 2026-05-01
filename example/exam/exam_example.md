---
title: "인공지능"
semester: "Spring, 2026"
exam-type: "Midterm"
lang: "ko"
mainfont: "Noto Sans CJK KR"
CJKmainfont: "Noto Sans CJK KR"
pdf-engine: xelatex
syntax-highlighting: idiomatic
---

<!-- pandock midterm_v3_student.md -o midterm_v3_student.pdf --template suvlab_exam --pdf-engine xelatex --syntax-highlighting idiomatic -->

1. 머신러닝의 학습 방식 중 레이블이 있는 데이터를 사용하여 입력과 출력의 관계를 학습하는 방식을 무엇이라고 하는가? (3점)


   ```{=latex}
   \answerboxS
   ```

1. KL Divergence와 달리 대칭성(symmetry)을 만족하며 무한대 값이 될 수 없는 Divergence는 무엇인가? (3점)


   ```{=latex}
   \answerboxS
   ```
1. Z-Score 표준화와 Min-Max 정규화의 수식을 각각 쓰고, 이상치에 대한 강건성 측면에서 비교하시오. (3점)

$$\mathcal{L}_{BCE} = -\frac{1}{N}\sum_{i=1}^N \left[y_i \log\hat{y}_i + (1-y_i)\log(1-\hat{y}_i)\right]$$

   ```{=latex}
   \answerboxL
   ```

1. 다음 코드의 출력 결과를 쓰시오. (3점)

    ```python
    import numpy as np

    A = np.array([1, 1, 0, 1]).reshape(2, 2)
    B = np.array([2, 0, 3, 4]).reshape(2, 2)

    print("A * B:")
    print(A * B)

    print("A @ B:")
    print(A @ B)
    ```


    ```{=latex}
    \answerboxL
    ```


