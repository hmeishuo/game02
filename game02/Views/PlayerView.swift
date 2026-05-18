import SwiftUI

struct PlayerView: View {
    let character: PlayerCharacter
    let size: CGSize
    let isJumping: Bool
    let runPhase: Double

    var body: some View {
        Text(character == .cat ? "🐱" : "🐶")
            .font(.system(size: size.width * 0.8))
            .scaleEffect(x: isJumping ? 0.92 : 1.0, y: isJumping ? 1.08 : 1.0)
            .rotationEffect(.degrees(isJumping ? -8 : sin(runPhase * 8) * 2))
            .offset(y: isJumping ? -2 : sin(runPhase * 10) * 4)
            .shadow(color: .white.opacity(0.35), radius: 4, x: 0, y: 2)
            .frame(width: size.width, height: size.height)
    }
}
