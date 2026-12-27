========================================================
  DriveTune — Android APK & 모바일 앱 설치 가이드
========================================================

[중요 안내: 왜 TWA APK 방식을 추천하나요?]
Google 보안 정책상 일반 안드로이드 WebView(Capacitor 기본 웹뷰) 내부에서
Google OAuth 로그인을 시도하면 "403: disallowed_useragent" 오류가 발생합니다.

반면 아래 [방법 1: GitHub Pages + PWABuilder TWA APK]로 만들면
스마트폰의 크롬 엔진으로 실행되는 정식 Android .apk 파일이 생성되므로:
  1) Google 드라이브 로그인 100% 정상 작동 (403 차단 없음)
  2) 잠금화면 컨트롤 + 백그라운드 재생 완벽 지원
  3) PC에 Android Studio를 설치할 필요 없음 (전 과정 무료)

--------------------------------------------------------
[방법 1 (강력 추천)] 5분 만에 구글 로그인 되는 정식 APK 만들기
--------------------------------------------------------
1. GitHub(github.com)에 새 저장소(예: drivetune)를 만들고,
   이 ZIP 압축을 푼 폴더 안의 모든 파일(.github 폴더 포함)을 업로드합니다.
2. GitHub 저장소 상단 [Settings] -> [Pages] -> Source를
   "GitHub Actions"로 변경합니다.
   -> 약 1분 뒤 https://<내아이디>.github.io/drivetune/ 주소가 생성됩니다.
3. Google Cloud Console(DriveTune 프로젝트) -> [클라이언트] -> 웹 클라이언트 1
   -> [승인된 JavaScript 원본]에 아래 주소를 추가하고 저장합니다.
      https://<내아이디>.github.io
4. 이제 두 가지 중 편한 방법으로 갤럭시 폰에 설치하세요:
   (A) 가장 빠른 방법: 갤럭시 크롬에서 https://<내아이디>.github.io/drivetune/
       접속 -> 우측 상단 메뉴(⋮) -> [앱 설치] 또는 [홈 화면에 추가]
       (아이콘 생성 + 주소창 없는 전체화면 앱으로 바로 실행!)
   (B) 실제 .apk 파일이 필요할 때:
       PC 브라우저에서 https://www.pwabuilder.com 접속
       -> 내 주소(https://<내아이디>.github.io/drivetune/) 입력
       -> [Package For Stores] -> [Android] -> [Generate Package] 클릭
       -> 다운로드된 압축 안의 .apk 파일을 갤럭시 폰으로 옮겨 설치!

--------------------------------------------------------
[방법 2] GitHub Actions로 Capacitor APK 직접 빌드하기
--------------------------------------------------------
1. 위 1번처럼 GitHub 저장소에 이 프로젝트 파일들을 올립니다.
2. 저장소 상단 [Actions] 탭 -> 왼쪽 [Build DriveTune Android APK (Capacitor)]
   -> [Run workflow] 버튼 클릭.
3. 약 3분 뒤 완료되면 하단 Artifacts에서 DriveTune-debug-apk 다운로드.
   (※ Capacitor 기본 웹뷰는 Google OAuth 정책상 드라이브 로그인이
    차단될 수 있으므로, 드라이브 연동 앱은 방법 1을 권장합니다.)

--------------------------------------------------------
[PC 테스트 방법]
--------------------------------------------------------
이 폴더의 [PC_로컬실행.bat] 파일을 더블클릭하면
http://localhost:5500/index.html 로 바로 실행됩니다.
