import Combine
import SwiftUI

struct GamePlayView: View {
    @ObservedObject var viewModel: GameViewModel
    @State private var lastUpdateDate = Date()

    var body: some View {
        GeometryReader { geo in
            TimelineView(.animation) { context in
                ZStack(alignment: .top) {
                    background

                    LinearGradient(
                        colors: [
                            Color(red: 1.0, green: 0.82, blue: 0.62),
                            Color(red: 1.0, green: 0.67, blue: 0.48)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: viewModel.groundHeight)
                    .frame(maxHeight: .infinity, alignment: .bottom)

                    ForEach(viewModel.obstacles) { obstacle in
                        ObstacleView(obstacle: obstacle)
                            .position(
                                x: obstacle.x + obstacle.width / 2,
                                y: geo.size.height - viewModel.groundHeight - obstacle.height / 2
                            )
                    }

                    PlayerView(
                        character: viewModel.selectedCharacter,
                        size: CGSize(width: viewModel.playerWidth, height: viewModel.playerHeight),
                        isJumping: viewModel.playerY > 0,
                        runPhase: context.date.timeIntervalSinceReferenceDate
                    )
                    .position(
                        x: viewModel.playerX + viewModel.playerWidth / 2,
                        y: geo.size.height - viewModel.groundHeight - viewModel.playerHeight / 2 - viewModel.playerY
                    )

                    HUDView(
                        currentScore: viewModel.scoreRecord.current,
                        bestScore: viewModel.scoreRecord.best,
                        languageCode: viewModel.language.hudCode,
                        scoreLabel: viewModel.localized("score"),
                        bestLabel: viewModel.localized("best")
                    )
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.jump()
                }
                .overlay {
                    if viewModel.state == .gameOver {
                        GameOverView(viewModel: viewModel)
                    }
                }
                .onChange(of: context.date) { _, newDate in
                    let deltaTime = newDate.timeIntervalSince(lastUpdateDate)
                    lastUpdateDate = newDate
                    viewModel.update(
                        deltaTime: CGFloat(max(0, min(deltaTime, 1.0 / 20.0))),
                        sceneWidth: geo.size.width,
                        sceneHeight: geo.size.height
                    )
                }
                .onAppear {
                    lastUpdateDate = context.date
                }
            }
        }
    }

    private var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.43, green: 0.78, blue: 1.0),
                Color(red: 1.0, green: 0.89, blue: 0.48),
                Color(red: 1.0, green: 0.72, blue: 0.84)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
