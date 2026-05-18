import CoreGraphics
import Foundation

struct CollisionService {
    func isColliding(playerFrame: CGRect, obstacleFrame: CGRect) -> Bool {
        playerFrame.intersects(obstacleFrame)
    }
}
