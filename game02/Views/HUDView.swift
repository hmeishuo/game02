import SwiftUI

struct HUDView: View {
    let currentScore: Int
    let bestScore: Int
    let languageCode: String
    let scoreLabel: String
    let bestLabel: String

    var body: some View {
        HStack(spacing: 10) {
            Text("\(scoreLabel): \(currentScore)")
                .font(.headline)
            Spacer()
            Text(languageCode)
                .font(.subheadline.weight(.bold))
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.3))
                .clipShape(Capsule())
            Text("\(bestLabel): \(bestScore)")
                .font(.headline)
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .foregroundStyle(.white)
    }
}
