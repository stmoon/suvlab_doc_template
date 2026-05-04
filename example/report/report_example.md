---
title: "AVIS (Autonomous Vision-based Indoor Search) Drone Project Plan"
titlepage: true
titlepage-background: "imgs/bgimg.png"
titlepage-text-color: "800000"
titlepage-rule-color: "800000"
titlepage-rule-height: 2
titlepage-title-vspace: 6cm 
margin-top: 2.5cm
margin-bottom: 2.5cm
margin-left: 2.0cm
margin-right: 2.0cm
heading-color: "002060"
titlepage-logo: "imgs/cbnu_logo.png"
logo-width: 60mm
table-use-row-colors: true
toc: true
toc-own-page: true
author: ["SUVLab"]
date: "2026. 05."
subject: "Markdown"
keywords: [plan, avis]
numbersections: true
chapter-divider: true
lang: "ko"
mainfont: "Noto Serif CJK KR"
CJKmainfont: "Noto Serif CJK KR"
...


\newpage
# Introduction


본 프로젝트는 **제24회 한국로봇항공기경연대회** 중급부문에 참가하기 위해 수행된다.
한국로봇항공기경연대회(Korea Robot Aircraft Competition)는 국내 로봇항공기 기술 발전과 관련 인재 육성을 목적으로 매년 개최되는 권위 있는 대회로, 본 팀은 중급부문의 **멀티콥터형 드론 실내 조난자 탐색 임무**에 도전한다.

## Mission Overview

임무 구역은 30m × 20m 규모의 실내 공간으로, 바닥에는 폭 10cm의 구획선이 격자 형태로 표시되어 있다.
드론은 GPS를 사용하지 않고 오직 영상 기반의 Line Tracing 기술로 구획선을 따라 약 2m 고도를 유지하며 비행해야 한다.

![Mission Scenario](imgs/mission_scenario.png)


임무 시나리오는 다음 7단계로 구성된다.

1. **자동 이륙** (Command & Control 기반)
2. **임무구역 진입** — 격자형 구획선이 표시된 임무 공간 내에서 비행
3. **구획선 추종 비행** — GPS 없이 바닥 구획선을 따라 일정 고도 유지
4. **경로점 탐색** — 구획선 교차 지점에 무작위로 배치된 4개의 경로점 방문
5. **ArUcoMarker 식별** — 경로점 바닥에 배치된 50cm × 50cm ArUcoMarker를 하향 카메라로 식별하여 ID 및 위치 저장
6. **최적 구조 경로 추종** — 수집된 ArUcoMarker 번호 순서(역순)에 따라 경로점을 재방문하며 시작점으로 복귀
7. **자동 착륙** (Command & Control 기반)

## Scoring Criteria

총 **500점** 만점으로 다음 항목을 기준으로 평가한다.

| 평가 항목 | 배점 |
|---|---|
| 경로점 탐색 (위치 추정 + 식별) | 160점 |
| Line Tracing 성능 (고도유지 + 경로 이탈) | 70점 |
| 구조 경로 추종 성능 | 120점 |
| 임무 수행 시간 | 100점 |
| 가점 (하드웨어·소프트웨어 자체 개발) | 50점 |

경로점 위치 추정의 경우 수평 오차 0.5m 이내를 최고 등급(상)으로 평가하며, Line Tracing은 고도 유지 정도 및 구획선 이탈 정도에 따라 차등 점수가 부여된다.
하드웨어 및 소프트웨어를 자체 개발한 팀에게는 최대 50점의 가산점이 주어진다.

## Objectives

\newpage
# System Architecture


## Hardware 


## Software

소프트웨어 아키텍처는 **Mission Computer (Jetson ORIN)** 와 **FCC (Pixhawk v6x)** 로 구성된 이중 처리 구조를 채택한다. 두 플랫폼은 **Zenoh Router 또는 XRCE Agent** 를 통해 통신하며, Jetson ORIN에서 인식·위치추정·계획·제어 알고리즘을 실행하고 FCC에 명령을 전달하여 실제 비행을 수행한다.


