import Combine
import SwiftUI

struct RootGameView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.43, green: 0.78, blue: 1.0),
                    Color(red: 1.0, green: 0.70, blue: 0.42),
                    Color(red: 1.0, green: 0.55, blue: 0.78)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            switch viewModel.state {
            case .menu:
                MenuView(viewModel: viewModel)
            case .playing, .gameOver:
                GamePlayView(viewModel: viewModel)
            }
        }
    }
}
