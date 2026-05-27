//
//  SqueezeGaugeView..swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI
internal import Combine

// 씬 상태 정의
enum GameScene {
    case coffinDrag    // 관 여는 씬
    case squeezeGauge  // 게이지 씬
}

struct SqueezeGaugeView: View {

    // ✅ 현재 씬 상태 — 처음엔 관 드래그 씬
    @State private var currentScene: GameScene = .coffinDrag

    @State private var gaugeValue: Double = 0.0
    @State private var isSquezing: Bool = false
    @State private var showConfetti: Bool = false
    @State private var showFailEmoji: Bool = false

    let ticker = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()
    let targetGauge: Double = 0.75
    let fillSpeed: Double = 0.55

    var body: some View {
        ZStack {
            // ✅ 씬 분기
            switch currentScene {

            case .coffinDrag:
                // 관 드래그 씬
                CoffinDragView {
                    // 관이 열리면 게이지 씬으로 전환
                    withAnimation(.easeInOut(duration: 0.5)) {
                        currentScene = .squeezeGauge
                    }
                }

            case .squeezeGauge:
                // 기존 게이지 씬
                ZStack {
                    Color.black.ignoresSafeArea()

                    ConfettiSceneView(isVisible: showConfetti)
                    FailEmojiSceneView(isVisible: showFailEmoji)

                    HStack {
                        Spacer()
                        GaugeBarView(gaugeValue: gaugeValue, targetGauge: targetGauge)
                            .padding(.trailing, 40)
                    }

                    VStack {
                        Spacer()
                        Text("\(Int(gaugeValue * 100))%")
                            .font(.title.bold())
                            .foregroundColor(.white)
                            .monospacedDigit()

                        Text(statusText)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))
                            .padding(.bottom, 20)
                    }

                    PencilSqueezeView(
                        onBegan: { handleBegan() },
                        onEnded: { handleEnded() }
                    )
                }
                .onReceive(ticker) { _ in
                    handleTick()
                }
            }
        }
    }

    // ─────────────────────────────────────────
    // MARK: - 상태 텍스트 / 로직 (기존 그대로)
    // ─────────────────────────────────────────
    var statusText: String {
        if gaugeValue >= targetGauge { return "✅ 목표 도달! 지금 떼세요!" }
        if isSquezing { return "꾹 누르는 중..." }
        return "스퀴즈를 꾹 누르세요"
    }

    func handleBegan() {
        isSquezing = true
        showConfetti = false
        showFailEmoji = false
    }

    func handleEnded() {
        isSquezing = false
        if gaugeValue >= targetGauge {
            triggerConfetti()
        } else {
            triggerFailEmoji()
        }
        withAnimation(.easeOut(duration: 0.3)) {
            gaugeValue = 0.0
        }
    }

    func handleTick() {
        guard isSquezing else { return }
        gaugeValue = min(gaugeValue + fillSpeed * 0.05, 1.0)
    }

    func triggerConfetti() {
        showConfetti = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            showConfetti = false
        }
    }

    func triggerFailEmoji() {
        showFailEmoji = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            showFailEmoji = false
        }
    }
}

#Preview {
    SqueezeGaugeView()
}
