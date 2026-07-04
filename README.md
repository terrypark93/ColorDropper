# ColorDropper

ColorDropper는 화면에서 현재 마우스 커서가 가리키는 픽셀의 색상을 확인하고, 전역 핫키로 Delphi `TColor` 또는 HTML Color 값을 클립보드에 바로 복사할 수 있는 Windows용 컬러 픽커입니다.

![ColorDropper main screen](docs/Image0.jpg)

## 주요 기능

- 마우스 커서 주변을 확대해서 현재 픽셀 색상 확인
- Delphi `TColor` 형식과 HTML `#RRGGBB` 형식 동시 표시
- 전역 핫키로 색상값 즉시 복사
- 화면 위에 떠 있는 작은 도구창 형태로 동작
- 색상 변환 및 RGB 조정 유틸리티 제공
- 위치 고정, 색상값 표시/숨김 토글 지원

## 다운로드 및 실행

저장소를 내려받은 뒤 `ColorDropper.exe`를 실행하면 됩니다.

```powershell
git clone https://github.com/terrypark93/ColorDropper.git
cd ColorDropper
.\ColorDropper.exe
```

실행 후 프로그램은 마우스 위치를 따라다니며 현재 색상을 표시합니다. 트레이 아이콘 메뉴에서도 주요 기능을 사용할 수 있습니다.

## 핫키

| 기능 | 핫키 | 클립보드에 복사되는 값 |
| --- | --- | --- |
| 위치 고정/해제 | `Ctrl` + `` ` `` | - |
| Delphi Color 복사 | `Ctrl` + `,` | Delphi `TColor` 값 |
| HTML Color 복사 | `Ctrl` + `.` | HTML `#RRGGBB` 값 |
| 색상값 보기/감추기 | `Ctrl` + `/` | - |

## 화면

### 메인 컬러 드롭퍼

![Main dropper](docs/Image0.jpg)

### 색상값 및 변환 유틸리티

![Color utility](docs/Image1.jpg)

### 도움말

![Help dialog](docs/Image2.jpg)

## 빌드

이 프로젝트는 Delphi VCL 애플리케이션입니다.

1. RAD Studio 또는 Delphi에서 `ColorDropper.dproj`를 엽니다.
2. `Win32` 플랫폼을 선택합니다.
3. `Release` 또는 `Debug` 구성으로 빌드합니다.

프로젝트는 트레이 아이콘 컴포넌트로 `CoolTrayIcon`을 사용합니다. 빌드 환경에 해당 컴포넌트가 설치되어 있어야 합니다.

## 라이선스

MIT License
