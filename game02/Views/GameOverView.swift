import Combine
import SwiftUI

struct GameOverView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 14) {
            Text(viewModel.localized("gameover_title"))
                .font(.title.bold())
                .foregroundStyle(.white)
            Text("\(viewModel.localized("score")): \(viewModel.scoreRecord.current)")
                .font(.headline)
                .foregroundStyle(.white)
            Text("\(viewModel.localized("best")): \(viewModel.scoreRecord.best)")
                .font(.headline)
                .foregroundStyle(.white)

            Button(viewModel.localized("try_again")) {
                viewModel.startGame()
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(red: 1.0, green: 0.70, blue: 0.42))

            Button(viewModel.localized("back_menu")) {
                viewModel.returnToMenu()
            }
            .buttonStyle(.bordered)
            .tint(.white)
        }
        .padding(24)
        .background(Color.black.opacity(0.42))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}
