import Combine
import CoreGraphics
import Foundation
import SwiftUI

@MainActor
final class GameViewModel: ObservableObject {
    @Published var state: GameState = .menu {
        didSet {
            updateBackgroundMusic(for: state)
        }
    }
    @Published var selectedCharacter: PlayerCharacter = .cat
    @Published var obstacles: [Obstacle] = []
    @Published var scoreRecord = ScoreRecord()
    @Published var playerY: CGFloat = 0
    @Published var language: AppLanguage
    @Published var isMusicEnabled: Bool

    let groundHeight: CGFloat = 110
    let playerWidth: CGFloat = 64
    let playerHeight: CGFloat = 64
    let playerX: CGFloat = 90

    private let jumpVelocity: CGFloat = 650
    private let gravity: CGFloat = 1600

    private var verticalVelocity: CGFloat = 0
    private var worldSpeed: CGFloat = 220
    private var spawnTimer: CGFloat = 0
    private var nextSpawnTime: CGFloat = 1.2
    private var elapsedTime: CGFloat = 0
    private var scoreCarry: CGFloat = 0

    private let collisionService = CollisionService()
    private let scoreService = ScoreService()
    private let obstacleGenerator = ObstacleGenerator()
    private let localizationService = LocalizationService()
    private let audioService = AudioService()

    init() {
        let savedLanguage = localizationService.loadLanguage()
        language = savedLanguage
        isMusicEnabled = true
        scoreRecord.best = scoreService.loadBestScore()
        audioService.setEnabled(isMusicEnabled)
        updateBackgroundMusic(for: .menu)
    }

    func startGame() {
        state = .playing
        scoreRecord.current = 0
        obstacles.removeAll()
        playerY = 0
        verticalVelocity = 0
        worldSpeed = 220
        spawnTimer = 0
        elapsedTime = 0
        nextSpawnTime = randomSpawnTime()
        scoreCarry = 0
    }

    func returnToMenu() {
        state = .menu
    }

    func setLanguage(_ newLanguage: AppLanguage) {
        language = newLanguage
        localizationService.saveLanguage(newLanguage)
    }

    func setMusicEnabled(_ enabled: Bool) {
        isMusicEnabled = enabled
        audioService.setEnabled(enabled)
    }

    func localized(_ key: String) -> String {
        localizationService.localized(key, language: language)
    }

    func jump() {
        guard state == .playing, playerY == 0 else { return }
        verticalVelocity = jumpVelocity
    }

    func update(deltaTime: CGFloat, sceneWidth: CGFloat, sceneHeight: CGFloat) {
        guard state == .playing else { return }

        elapsedTime += deltaTime
        updateDifficulty()
        updatePlayer(deltaTime: deltaTime)
        updateObstacles(deltaTime: deltaTime, sceneWidth: sceneWidth)
        handleScoring(deltaTime: deltaTime)
        checkCollisions(sceneHeight: sceneHeight)
    }

    private func updatePlayer(deltaTime: CGFloat) {
        verticalVelocity -= gravity * deltaTime
        playerY += verticalVelocity * deltaTime

        if playerY <= 0 {
            playerY = 0
            verticalVelocity = 0
        }
    }

    private func updateObstacles(deltaTime: CGFloat, sceneWidth: CGFloat) {
        spawnTimer += deltaTime

        if spawnTimer >= nextSpawnTime {
            spawnTimer = 0
            nextSpawnTime = randomSpawnTime()
            let obstacle = obstacleGenerator.makeObstacle(at: sceneWidth + 40)
            obstacles.append(obstacle)
        }

        for index in obstacles.indices {
            obstacles[index].x -= worldSpeed * deltaTime
        }

        obstacles.removeAll { $0.x + $0.width < -20 }
    }

    private func handleScoring(deltaTime: CGFloat) {
        scoreCarry += deltaTime * 10
        if scoreCarry >= 1 {
            let gained = Int(scoreCarry)
            scoreRecord.current += gained
            scoreCarry -= CGFloat(gained)
        }

        for index in obstacles.indices {
            if !obstacles[index].hasScored && obstacles[index].x + obstacles[index].width < playerX {
                obstacles[index].hasScored = true
                scoreRecord.current += 5
            }
        }

        if scoreRecord.current > scoreRecord.best {
            scoreRecord.best = scoreRecord.current
            scoreService.saveBestScore(scoreRecord.best)
        }
    }

    private func checkCollisions(sceneHeight: CGFloat) {
        let rawPlayerFrame = CGRect(
            x: playerX,
            y: sceneHeight - groundHeight - playerHeight - playerY,
            width: playerWidth,
            height: playerHeight
        )
        let playerFrame = rawPlayerFrame.insetBy(dx: 10, dy: 8)

        for obstacle in obstacles {
            let rawObstacleFrame = CGRect(
                x: obstacle.x,
                y: sceneHeight - groundHeight - obstacle.height,
                width: obstacle.width,
                height: obstacle.height
            )
            let obstacleFrame = rawObstacleFrame.insetBy(dx: 6, dy: 6)

            if collisionService.isColliding(playerFrame: playerFrame, obstacleFrame: obstacleFrame) {
                state = .gameOver
                return
            }
        }
    }

    private func updateDifficulty() {
        let multiplier = pow(1.08, elapsedTime / 15)
        worldSpeed = 220 * multiplier
    }

    private func randomSpawnTime() -> CGFloat {
        CGFloat.random(in: 1.1 ... 1.8)
    }

    private func updateBackgroundMusic(for state: GameState) {
        switch state {
        case .menu:
            audioService.play(.menu)
        case .playing, .gameOver:
            audioService.play(.gameplay)
        }
    }
}
