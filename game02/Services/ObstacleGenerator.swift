import CoreGraphics
import Foundation

struct ObstacleGenerator {
    func makeObstacle(at x: CGFloat) -> Obstacle {
        let kind = ObstacleKind.allCases.randomElement() ?? .dogCan
        switch kind {
        case .dogCan:
            return Obstacle(kind: kind, x: x, width: 48, height: 48)
        case .catTower:
            return Obstacle(kind: kind, x: x, width: 42, height: 76)
        case .bonePlant:
            return Obstacle(kind: kind, x: x, width: 44, height: 60)
        }
    }
}
