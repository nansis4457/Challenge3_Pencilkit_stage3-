//
//  PencilSqueezeView..swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI
import UIKit

// ─────────────────────────────────────────
// MARK: - Squeeze 감지 Coordinator
// UIPencilInteractionDelegate를 채택해서
// began / ended 이벤트를 위로 전달해요.
// ─────────────────────────────────────────
class SqueezeCoordinator: NSObject, UIPencilInteractionDelegate {
    var onBegan: (() -> Void)?
    var onEnded: (() -> Void)?

    func pencilInteraction(
        _ interaction: UIPencilInteraction,
        didReceiveSqueeze squeeze: UIPencilInteraction.Squeeze
    ) {
        switch squeeze.phase {
        case .began:
            onBegan?()
        case .ended, .cancelled:
            onEnded?()
        default:
            break
        }
    }
}

// ─────────────────────────────────────────
// MARK: - SwiftUI 브릿지 뷰
// UIView에 UIPencilInteraction을 붙이고
// 콜백을 SwiftUI로 올려줘요.
// ─────────────────────────────────────────
struct PencilSqueezeView: UIViewRepresentable {
    var onBegan: (() -> Void)?
    var onEnded: (() -> Void)?

    func makeCoordinator() -> SqueezeCoordinator {
        let c = SqueezeCoordinator()
        c.onBegan = onBegan
        c.onEnded = onEnded
        return c
    }

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        let interaction = UIPencilInteraction()
        interaction.delegate = context.coordinator
        interaction.isEnabled = true
        view.addInteraction(interaction)
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        context.coordinator.onBegan = onBegan
        context.coordinator.onEnded = onEnded
    }
}
