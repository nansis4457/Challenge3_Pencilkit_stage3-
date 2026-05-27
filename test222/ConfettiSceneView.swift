//
//  ConfettiSceneView.swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import Foundation
import SwiftUI
import SpriteKit

// ─────────────────────────────────────────
// MARK: - Confetti SKScene
// confetti 파티클을 생성하고 떨어뜨려요.
// ─────────────────────────────────────────
class ConfettiScene: SKScene {

    func launchConfetti() {
        let colors: [UIColor] = [
            .systemRed, .systemYellow, .systemGreen,
            .systemBlue, .systemPurple, .systemOrange
        ]

        for _ in 0..<50 {
            let node = SKShapeNode(
                rectOf: CGSize(width: 10, height: 10),
                cornerRadius: 2
            )
            node.fillColor = colors.randomElement()!
            node.strokeColor = .clear
            node.position = CGPoint(
                x: CGFloat.random(in: 0...size.width),
                y: size.height + 10
            )
            addChild(node)

            let fall = SKAction.moveBy(
                x: CGFloat.random(in: -80...80),
                y: -size.height - 50,
                duration: Double.random(in: 1.5...3.0)
            )
            let rotate = SKAction.repeatForever(
                SKAction.rotate(
                    byAngle: .pi * 2,
                    duration: Double.random(in: 0.3...0.8)
                )
            )
            let fade = SKAction.fadeOut(withDuration: 2.5)
            let remove = SKAction.removeFromParent()

            node.run(rotate)
            node.run(SKAction.sequence([
                SKAction.group([fall, fade]),
                remove
            ]))
        }
    }
}

// ─────────────────────────────────────────
// MARK: - Confetti SwiftUI 래퍼 뷰
// showConfetti가 true가 되는 순간
// confetti를 자동으로 발사해요.
// ─────────────────────────────────────────
struct ConfettiSceneView: View {

    let isVisible: Bool

    // Scene은 한 번만 생성
    @State private var scene: ConfettiScene = {
        let s = ConfettiScene()
        s.backgroundColor = .clear
        s.scaleMode = .resizeFill
        return s
    }()

    var body: some View {
        SpriteView(scene: scene, options: [.allowsTransparency])
            .ignoresSafeArea()
            .allowsHitTesting(false)
            // isVisible이 true로 바뀌는 순간 confetti 발사
            .onChange(of: isVisible) { oldValue, newValue in
                if newValue {
                    scene.launchConfetti()
                }
            }
    }
}
