
# Requirement
- build 수행시 directory path는 목표가 되는  markdown 파일의 위치를 기준으로 한다.
- -o 옵션의 기본 디렉토리 경로는 현재 build.sh가 수행되는 경로를 기준으로 한다.
- -f 옵션이 명시가 안되는 경우 단순하게 markdown 파일을 기본 스타일로 pdf로 변환해야 한다.
- build.sh는 추후에 다양한 format이 적용될 수 있도록 -f 옵션에 대한 부분(예: exam, paper, report) 등을 함수 형태로 분리하여 변경이 용이하도록 구현되어야 한다.
- 
