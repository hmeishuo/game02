import Foundation

struct ScoreService {
    private let bestScoreKey = "bestScore"

    func loadBestScore() -> Int {
        UserDefaults.standard.integer(forKey: bestScoreKey)
    }

    func saveBestScore(_ score: Int) {
        UserDefaults.standard.set(score, forKey: bestScoreKey)
    }
}
