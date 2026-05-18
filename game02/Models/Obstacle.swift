import CoreGraphics
import Foundation

enum ObstacleKind: CaseIterable {
    case dogCan
    case catTower
    case bonePlant

    var label: String {
        switch self {
        case .dogCan:
            return "Dog Can"
        case .catTower:
            return "Cat Tower"
        case .bonePlant:
            return "Bone Plant"
        }
    }
}

struct Obstacle: Identifiable {
    let id = UUID()
    let kind: ObstacleKind
    var x: CGFloat
    let width: CGFloat
    let height: CGFloat
    var hasScored: Bool = false

    var frame: CGRect {
        CGRect(x: x, y: 0, width: width, height: height)
    }
}
