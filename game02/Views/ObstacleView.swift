import SwiftUI

struct ObstacleView: View {
    let obstacle: Obstacle

    var body: some View {
        VStack(spacing: 2) {
            Text(icon)
                .font(.system(size: 34))
            Text(label)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(Color(red: 0.22, green: 0.24, blue: 0.35))
        }
        .frame(width: obstacle.width, height: obstacle.height)
    }

    private var icon: String {
        switch obstacle.kind {
        case .dogCan:
            return "🥫"
        case .catTower:
            return "🪵"
        case .bonePlant:
            return "🦴"
        }
    }

    private var label: String {
        switch obstacle.kind {
        case .dogCan:
            return "Can"
        case .catTower:
            return "Tower"
        case .bonePlant:
            return "Plant"
        }
    }
}
