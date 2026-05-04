# Report 템플릿 사용법

Markdown 파일의 YAML 프론트매터(front matter)에 아래 설정값을 지정하여 PDF 출력을 제어합니다.

```bash
./build.sh <input.md> -f report [-o output.pdf]
```

---

## 기본 문서 정보

| 키 | 타입 | 설명 | 예시 |
|----|------|------|------|
| `title` | string | 문서 제목 | `"프로젝트 계획서"` |
| `subtitle` | string | 부제목 | `"SUVLab Team"` |
| `author` | list | 저자 목록 | `[홍길동, 김철수]` |
| `date` | string | 날짜 | `"2024-01-01"` |
| `subject` | string | 문서 주제 (PDF 메타데이터) | `"Markdown"` |
| `keywords` | list | 키워드 (PDF 메타데이터) | `[drone, vision]` |
| `lang` | string | 문서 언어 (하이픈 규칙 등에 영향) | `"ko"`, `"en"` |
| `abstract` | string | 요약문 (본문 앞에 출력) | `\|` 블록 문자열 |

---

## 표지 (Title Page)

| 키 | 타입 | 기본값 | 설명 |
|----|------|--------|------|
| `titlepage` | bool | `false` | 표지 활성화 |
| `titlepage-background` | path | — | 표지 배경 이미지 경로 (입력 파일 기준 상대경로) |
| `titlepage-color` | hex | — | 표지 배경 색상 (`"FFFFFF"`) |
| `titlepage-text-color` | hex | `"000000"` | 표지 텍스트 색상 |
| `titlepage-rule-color` | hex | `"000000"` | 표지 구분선 색상 |
| `titlepage-rule-height` | number | `0` | 표지 구분선 두께(pt) |
| `titlepage-title-vspace` | length | — | 제목 위 여백 (`"4cm"`) |
| `titlepage-logo` | path | — | 표지 로고 이미지 경로 |
| `logo-width` | length | `"60mm"` | 로고 너비 |

---

## 여백 (Margins)

| 키 | 타입 | 기본값 | 설명 |
|----|------|--------|------|
| `margin-top` | length | `"2.5cm"` | 상단 여백 |
| `margin-bottom` | length | `"2.5cm"` | 하단 여백 |
| `margin-left` | length | `"2.5cm"` | 좌측 여백 |
| `margin-right` | length | `"2.5cm"` | 우측 여백 |
| `papersize` | string | `"a4"` | 용지 크기 (`"a4"`, `"letter"`) |
| `fontsize` | string | `"11pt"` | 기본 글꼴 크기 |

---

## 목차 (Table of Contents)

| 키 | 타입 | 기본값 | 설명 |
|----|------|--------|------|
| `toc` | bool | `false` | 목차 출력 여부 |
| `toc-own-page` | bool | `false` | 목차를 별도 페이지에 출력 |
| `toc-title` | string | `"Contents"` | 목차 제목 |
| `lof` | bool | `false` | 그림 목록(List of Figures) 출력 |
| `lot` | bool | `false` | 표 목록(List of Tables) 출력 |
| `numbersections` | bool | `false` | 섹션 번호 자동 부여 |
| `secnumdepth` | number | `3` | 번호 부여 섹션 깊이 |

---

## 폰트 (Fonts)

xelatex 기반이므로 시스템에 설치된 폰트명을 그대로 사용합니다.

| 키 | 타입 | 설명 |
|----|------|------|
| `mainfont` | string | 본문 폰트 (`"Noto Serif CJK KR"`) |
| `sansfont` | string | 산세리프 폰트 |
| `monofont` | string | 고정폭 폰트 (코드 블록 등) |
| `mathfont` | string | 수식 폰트 |
| `CJKmainfont` | string | CJK(한중일) 본문 폰트 (`"Noto Serif CJK KR"`) |
| `CJKsansfont` | string | CJK 산세리프 폰트 |
| `CJKmonofont` | string | CJK 고정폭 폰트 |
| `linestretch` | number | 줄 간격 배율 (`1.5`) |

> 한국어 문서는 `mainfont`와 `CJKmainfont`를 함께 지정합니다.

---

## 색상 (Colors)

모든 색상값은 `#` 없이 6자리 HEX 문자열로 지정합니다.

| 키 | 기본값 | 설명 |
|----|--------|------|
| `heading-color` | — | 제목(헤딩) 색상 |
| `colorlinks` | `false` | 링크에 색상 적용 여부 |
| `linkcolor` | `"Maroon"` | 내부 링크 색상 |
| `urlcolor` | `"Blue"` | URL 링크 색상 |
| `citecolor` | `"Blue"` | 인용 링크 색상 |
| `toccolor` | — | 목차 링크 색상 |

---

## 헤더 / 푸터 (Header & Footer)

| 키 | 설명 | 사용 가능 변수 |
|----|------|----------------|
| `header-left` | 헤더 좌측 | `\thetitle`, `\theauthor`, `\thedate` |
| `header-center` | 헤더 중앙 | |
| `header-right` | 헤더 우측 | |
| `footer-left` | 푸터 좌측 | |
| `footer-center` | 푸터 중앙 | |
| `footer-right` | 푸터 우측 | `\thepage` (페이지 번호) |
| `disable-header-and-footer` | `true` 시 헤더/푸터 비활성화 | |

---

## 페이지 배경 (Page Background)

| 키 | 타입 | 설명 |
|----|------|------|
| `page-background` | path | 모든 페이지에 적용할 배경 이미지 경로 |
| `page-background-opacity` | number | 배경 투명도 (`0.0` ~ `1.0`, 기본 `0.2`) |
| `watermark` | string | 워터마크 텍스트 |

---

## 표 (Tables)

| 키 | 타입 | 기본값 | 설명 |
|----|------|--------|------|
| `table-use-row-colors` | bool | `false` | 표 행 교차 색상 적용 |

---

## 챕터 구분 (Chapter Layout)

| 키 | 타입 | 기본값 | 설명 |
|----|------|--------|------|
| `book` | bool | `false` | `scrbook` 클래스 사용 (챕터 구분 강화) |
| `chapter-divider` | bool | `false` | 챕터 시작 전 구분 페이지 삽입 |

---

## 예시 프론트매터

```yaml
---
title: "문서 제목"
subtitle: "부제목"
author: [홍길동]
date: "2024-01-01"
lang: "ko"

titlepage: true
titlepage-background: "imgs/bgimg.png"
titlepage-text-color: "FFFFFF"
titlepage-rule-color: "002060"
titlepage-rule-height: 2
titlepage-title-vspace: 4cm

margin-top: 3cm
margin-bottom: 3cm
margin-left: 2.0cm
margin-right: 2.0cm

heading-color: "002060"

toc: true
toc-own-page: true
numbersections: true

mainfont: "Noto Serif CJK KR"
CJKmainfont: "Noto Serif CJK KR"

table-use-row-colors: true
---
```
