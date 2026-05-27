//
//  GaugeBarView.swift.swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI

// ─────────────────────────────────────────
// MARK: - 게이지 바 뷰
// gaugeValue와 targetGauge를 받아서
// 막대 + 목표선을 그려주는 역할만 해요.
// ─────────────────────────────────────────
struct GaugeBarView: View {

    // 부모로부터 현재 게이지 값을 받아요 (0.0 ~ 1.0)
    let gaugeValue: Double

    // 목표 지점 (기본값 0.85)
    let targetGauge: Double

    // 막대 전체 높이
    private let barHeight: CGFloat = 280
    private let barWidth: CGFloat = 80

    var body: some View {
        ZStack(alignment: .bottom) {

            // 배경 바
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.15))
                .frame(width: barWidth, height: barHeight)

            // 채워지는 게이지
            RoundedRectangle(cornerRadius: 12)
                .fill(gaugeBarColor)
                .frame(width: barWidth, height: barHeight * min(gaugeValue, 1.0))
                .animation(.linear(duration: 0.05), value: gaugeValue)

            // 목표 지점 표시선
            // 막대 하단 기준으로 targetGauge 비율 위치에 그려요
            Rectangle()
                .fill(Color.white)
                .frame(width: barWidth, height: 3)
                .offset(y: -barHeight * targetGauge)
        }
    }

    // 게이지 값에 따라 색상 변경
    var gaugeBarColor: Color {
        if gaugeValue >= targetGauge { return .green }
        if gaugeValue > 0.5 { return .yellow }
        return .cyan
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        GaugeBarView(gaugeValue: 0.9, targetGauge: 0.75)
    }
}
