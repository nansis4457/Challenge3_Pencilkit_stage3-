//
//  CoffinDragView..swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI
import UIKit

struct CoffinDragView: View {

    var onOpened: (() -> Void)?

    @State private var dragOffset: CGFloat = 0.0
    @State private var isAnimating: Bool = false

    private let coffinWidth: CGFloat = UIScreen.main.bounds.width

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            // ── 관 뒷배경 ────────────────────────────
            // 관이 열렸을 때 안쪽이 보이는 부분
            // 실제 앱에서 코리카멘 이미지로 교체 예정
            Rectangle()
                .fill(Color.brown.opacity(0.4))
                .frame(width: 150, height: 180)
                .overlay(
                    Text("코리카멘 등장!")
                        .foregroundColor(.white.opacity(0.3))
                        .font(.caption)
                )

            // ── 관 뚜껑 이미지 (드래그되는 부분) ───────
            Image("coffin_lid")
                .resizable()
                // 비율 유지하면서 프레임에 맞춤
                // 이미지 비율에 따라 .fit / .fill 조절 가능
                .scaledToFit()
                .frame(width: coffinWidth)
                // 드래그한 거리만큼 오른쪽으로 이동
                .offset(x: dragOffset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            handleDragChanged(value: value)
                        }
                        .onEnded { value in
                            handleDragEnded(value: value)
                        }
                )

            // ── 진행도 표시 ─────────────────────────
            VStack {
                HStack {
                    Text("열림: \(Int((dragOffset / coffinWidth) * 100))%")
                        .foregroundColor(.white)
                        .font(.caption)
                        .padding(8)
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(8)
                    Spacer()
                }
                Spacer()

                Text("오른쪽으로 드래그해서 관을 여세요")
                    .foregroundColor(.white.opacity(0.5))
                    .font(.caption)
                    .padding(.bottom, 60)
            }
            .padding(.horizontal, 16)
            .padding(.top, 60)
        }
    }

    // ─────────────────────────────────────────
    // MARK: - 드래그 중
    // ─────────────────────────────────────────
    func handleDragChanged(value: DragGesture.Value) {
        guard !isAnimating else { return }

        // 오른쪽 방향만 허용, 화면 너비 이상 이동 불가
        dragOffset = min(max(0, value.translation.width), coffinWidth)
    }

    // ─────────────────────────────────────────
    // MARK: - 드래그 종료
    // ─────────────────────────────────────────
    func handleDragEnded(value: DragGesture.Value) {
        guard !isAnimating else { return }

        let movedRatio = dragOffset / coffinWidth

        if movedRatio >= 0.5 {
            // 절반 이상 → 자동으로 끝까지 열기
            openCoffinAutomatically()
        } else {
            // 절반 미만 → 원위치 복귀
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                dragOffset = 0.0
            }
        }
    }

    // ─────────────────────────────────────────
    // MARK: - 자동으로 끝까지 열기
    // ─────────────────────────────────────────
    func openCoffinAutomatically() {
        isAnimating = true

        withAnimation(.easeOut(duration: 0.3)) {
            dragOffset = coffinWidth
        }

        // 애니메이션 완료 후 씬 전환
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            onOpened?()
        }
    }
}

#Preview {
    CoffinDragView(onOpened: {
        print("관 열림!")
    })
}
