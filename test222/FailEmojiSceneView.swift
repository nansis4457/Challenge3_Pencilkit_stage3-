//
//  FailEmojiSceneView.swift
//  test222
//
//  Created by 이환훈 on 5/27/26.
//

import SwiftUI
import SpriteKit

// ─────────────────────────────────────────
// MARK: - 실패 이모지 SKScene
// 실패 시 이모지가 위에서 떨어져요.
// ─────────────────────────────────────────
class FailEmojiScene: SKScene {

    func launchEmojis() {
        let emojis = ["😢", "💀", "💔", "😵", "❌", "🫠"]

        for _ in 0..<20 {
            let label = SKLabelNode(text: emojis.randomElement()!)
            label.fontSize = CGFloat.random(in: 28...48)
            label.position = CGPoint(
                x: CGFloat.random(in: 0...size.width),
                y: size.height + 20
            )
            addChild(label)

            let fall = SKAction.moveBy(
                x: CGFloat.random(in: -60...60),
                y: -size.height - 60,
                duration: Double.random(in: 1.5...3.0)
            )
            let rotate = SKAction.repeatForever(
                SKAction.rotate(
                    byAngle: .pi * 2,
                    duration: Double.random(in: 0.5...1.2)
                )
            )
            let fade = SKAction.fadeOut(withDuration: 2.5)
            let remove = SKAction.removeFromParent()

            label.run(rotate)
            label.run(SKAction.sequence([
                SKAction.group([fall, fade]),
                remove
            ]))
        }
    }
}

// ─────────────────────────────────────────
// MARK: - 실패 이모지 SwiftUI 래퍼 뷰
// isVisible이 true가 되는 순간 이모지 발사
// ─────────────────────────────────────────
struct FailEmojiSceneView: View {

    let isVisible: Bool

    @State private var scene: FailEmojiScene = {
        let s = FailEmojiScene()
        s.backgroundColor = .clear
        s.scaleMode = .resizeFill
        return s
    }()

    var body: some View {
        SpriteView(scene: scene, options: [.allowsTransparency])
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .onChange(of: isVisible) { oldValue, newValue in
                if newValue {
                    scene.launchEmojis()
                }
            }
    }
}
