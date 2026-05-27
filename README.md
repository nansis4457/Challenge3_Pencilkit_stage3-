# Challenge3_Pencilkit_stage3-
Apple's Technology - PencilKit challenge 

# Stage 3 — 거미소굴 코리카멘 데모 앱

Apple Pencil Pro의 기능을 검증하기 위한 프로토타입입니다.  
SwiftUI + SpriteKit + PencilKit 기반으로 구현했어요.

---

## 기능

| 씬 | 동작 |
|----|------|
| 씬 1 — 관 열기 | Pencil로 관 뚜껑을 좌→우 드래그, 절반 이상 밀면 자동으로 열림 |
| 씬 2 — 게이지 채우기 | Pencil Pro 스퀴즈를 꾹 누르는 동안 게이지가 차고, 목표 도달 후 떼면 성공 |

---

## 파일 구조

```
├── CoffinDragView.swift          # 씬 1 — 관 드래그
├── SqueezeGaugeView.swift        # 메인 — 상태 관리 + 씬 전환
├── GaugeBarView.swift            # 게이지 바 UI
├── PencilSqueezeView.swift       # Pencil Pro 스퀴즈 감지 브릿지
├── ConfettiSceneView.swift       # 성공 시 confetti 효과
└── FailEmojiSceneView.swift      # 실패 시 이모지 효과
```

---

## 사용 기술

- **SwiftUI** — UI 구성 및 상태 관리
- **UIViewRepresentable** — UIKit의 UIPencilInteraction을 SwiftUI에 연결
- **UIPencilInteraction** — Apple Pencil Pro 스퀴즈 감지
- **DragGesture** — 관 뚜껑 드래그 처리
- **SpriteKit** — confetti / 실패 이모지 파티클 효과
- **Timer.publish** — 게이지 자동 증가 타이머

---

## 실행 조건

- Xcode 15 이상
- iOS 17 이상
- 스퀴즈 기능은 **Apple Pencil Pro 실기기** 필요
- 시뮬레이터에서는 화면 하단 테스트 버튼으로 대체 가능

---

## 주요 구현 포인트

### Pencil Pro 스퀴즈 감지
`UIPencilInteraction`은 UIKit 전용 API라 SwiftUI에서 직접 쓸 수 없어요.  
`UIViewRepresentable`로 감싸고 Coordinator 패턴으로 이벤트를 SwiftUI에 전달합니다.

```swift
func pencilInteraction(
    _ interaction: UIPencilInteraction,
    didReceiveSqueeze squeeze: UIPencilInteraction.Squeeze
) {
    switch squeeze.phase {
    case .began:             onBegan?()
    case .ended, .cancelled: onEnded?()
    default: break
    }
}
```

### 게이지 홀드 방식
스퀴즈를 누르고 있는 동안 `Timer.publish`가 0.05초마다 게이지를 증가시켜요.  
떼는 순간 목표 도달 여부를 판단하고 게이지는 즉시 0으로 리셋됩니다.

```swift
func handleTick() {
    guard isSquezing else { return }
    gaugeValue = min(gaugeValue + fillSpeed * 0.05, 1.0)
}
```

### 씬 전환
`enum`으로 씬 상태를 정의하고 `switch`로 분기합니다.

```swift
enum GameScene { case coffinDrag, squeezeGauge }

switch currentScene {
case .coffinDrag:    CoffinDragView { currentScene = .squeezeGauge }
case .squeezeGauge:  // 게이지 씬
}
```
