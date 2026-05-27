//
//  SqueezeTestButtonView.swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI

// ─────────────────────────────────────────
// MARK: - 시뮬레이터 테스트용 버튼
// 실기기 없이 began / ended를
// 버튼으로 흉내낼 수 있어요.
// ─────────────────────────────────────────
struct SqueezeTestButtonView: View {

    var onBegan: (() -> Void)?
    var onEnded: (() -> Void)?

    var body: some View {
        HStack(spacing: 16) {
            Button("누르기 (began)") {
                onBegan?()
            }
            .padding()
            .background(Color.blue.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(10)

            Button("떼기 (ended)") {
                onEnded?()
            }
            .padding()
            .background(Color.orange.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        SqueezeTestButtonView(
            onBegan: { print("began") },
            onEnded: { print("ended") }
        )
    }
}
